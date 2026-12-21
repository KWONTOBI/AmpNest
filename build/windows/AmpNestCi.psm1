<#
.SYNOPSIS
  Helpers for .github/workflows/windows.yml (public repo). Keeps the private app source out of the public log.

.DESCRIPTION
  This repository is public, so its Actions logs, job summaries and artifacts can be read by anyone. The app
  source is private (checked out into ./src at build time with a read-only deploy key). Compiler warnings, Gradle
  output, test stack traces and the private scripts' own messages quote that source, so:

  - Invoke-Quiet runs a build / test block with ALL PowerShell streams (stdout, stderr, Write-Host, warnings,
    verbose, debug) appended to <log dir>\<Name>.log, and prints only "<Name>: ok (N s)" or "<Name>: FAILED".
    While the block runs, GITHUB_STEP_SUMMARY points at a private file in the log dir, because some of the
    private scripts append tables (file names, sizes) to the run summary.
  - Write-Public is the only way a step prints something itself: short status lines (versions, counts, timings,
    hashes of the shipped installers). Never pass it text read from a log, a test report or a source file.
  - Protect-Logs zips the log dir plus the given folders and encrypts the zip for build/log-cert.pem with
    OpenSSL CMS (AES-256, RSA key transport). Only the encrypted .p7m is uploaded; the plain zip is deleted. The
    private key exists only on the owner's Mac (~/.ssh/ampnest_buildlog.key; build/decrypt-logs.sh).

  Rules for blocks passed to Invoke-Quiet: call Assert-Exit after every native command (exit codes are not
  checked for you), never call 'exit' inside a block (it would end the step without the status line), and start
  child processes only with their output redirected to files.
#>

$script:LogDir = if ($env:AMPNEST_LOG_DIR) { $env:AMPNEST_LOG_DIR } else { Join-Path $env:RUNNER_TEMP 'ampnest-logs' }

function Get-LogDir {
    if (-not (Test-Path -LiteralPath $script:LogDir)) { New-Item -ItemType Directory -Force -Path $script:LogDir | Out-Null }
    return $script:LogDir
}

function Write-Public([string]$Text) {
    Write-Host $Text
}

function Add-PublicSummary([string]$Text) {
    if ($env:GITHUB_STEP_SUMMARY) { $Text | Out-File -FilePath $env:GITHUB_STEP_SUMMARY -Append -Encoding utf8 }
}

function Assert-Exit([string]$What) {
    if ($global:LASTEXITCODE -ne 0) { throw "$What failed (exit $global:LASTEXITCODE)" }
}

function Invoke-Quiet {
    param(
        [Parameter(Mandatory = $true)][string]$Name,
        [Parameter(Mandatory = $true)][scriptblock]$Script,
        # For cleanup steps: a failure is logged but does not fail the step.
        [switch]$AllowFailure
    )
    $dir = Get-LogDir
    $safe = ($Name -replace '[^A-Za-z0-9._-]', '-')
    $log = Join-Path $dir "$safe.log"
    "==== $Name ($(Get-Date -Format o))" | Out-File -FilePath $log -Append -Encoding utf8
    $publicSummary = $env:GITHUB_STEP_SUMMARY
    $env:GITHUB_STEP_SUMMARY = Join-Path $dir 'private-step-summary.md'
    $sw = [Diagnostics.Stopwatch]::StartNew()
    $failed = $false
    try {
        $global:LASTEXITCODE = 0
        & $Script *>> $log
    } catch {
        $failed = $true
        try {
            (($_ | Out-String) + "`n" + $_.ScriptStackTrace) | Out-File -FilePath $log -Append -Encoding utf8
        } catch {
            # the log write itself failed; nothing more can be done without printing to the console
            $null = $_
        }
    } finally {
        $env:GITHUB_STEP_SUMMARY = $publicSummary
    }
    $secs = [int]$sw.Elapsed.TotalSeconds
    if ($failed -and -not $AllowFailure) {
        Write-Host "::error::$Name FAILED after $secs s. Details are only in the encrypted log artifact (build/decrypt-logs.sh)."
        exit 1
    }
    if ($failed) { Write-Public "${Name}: failed after $secs s (ignored; see the encrypted logs)" } else { Write-Public "${Name}: ok ($secs s)" }
}

# Sums JUnit XML reports (Gradle test results) under the given folders: tests / failures / errors / skipped.
function Get-JUnitTotals([string[]]$Folders) {
    $t = [ordered]@{ suites = 0; tests = 0; failures = 0; errors = 0; skipped = 0 }
    foreach ($f in $Folders) {
        if (-not (Test-Path -LiteralPath $f)) { continue }
        foreach ($x in Get-ChildItem -LiteralPath $f -Recurse -File -Filter 'TEST-*.xml') {
            $s = ([xml](Get-Content -Raw -LiteralPath $x.FullName)).testsuite
            $t.suites++
            $t.tests += [int]$s.tests; $t.failures += [int]$s.failures; $t.errors += [int]$s.errors; $t.skipped += [int]$s.skipped
        }
    }
    return [pscustomobject]$t
}

function Find-OpenSsl {
    $candidates = @()
    $cmd = Get-Command openssl -ErrorAction SilentlyContinue
    if ($cmd) { $candidates += $cmd.Source }
    $candidates += @(
        (Join-Path $env:ProgramFiles 'OpenSSL\bin\openssl.exe'),
        (Join-Path $env:ProgramFiles 'Git\usr\bin\openssl.exe'),
        (Join-Path $env:ProgramFiles 'Git\mingw64\bin\openssl.exe')
    )
    foreach ($c in $candidates) {
        if ($c -and (Test-Path -LiteralPath $c)) { return $c }
    }
    throw "openssl.exe not found"
}

# Zips the log dir and the given extra folders, encrypts the zip for the certificate and deletes the plain zip.
# Returns the .p7m path. Fails closed: when encryption fails nothing is left to upload.
function Protect-Logs {
    param(
        [Parameter(Mandatory = $true)][string]$Name,
        [Parameter(Mandatory = $true)][string]$Cert,
        [Parameter(Mandatory = $true)][string]$OutDir,
        [string[]]$Include = @()
    )
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $stage = Join-Path $env:RUNNER_TEMP "ampnest-logs-stage-$Name"
    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
    New-Item -ItemType Directory -Force -Path $stage | Out-Null
    $logDir = Get-LogDir
    Copy-Item -LiteralPath $logDir -Destination (Join-Path $stage 'logs') -Recurse -Force
    foreach ($item in $Include) {
        if (-not $item -or -not (Test-Path -LiteralPath $item)) { continue }
        $full = (Resolve-Path -LiteralPath $item).Path
        $rel = $full
        if ($env:GITHUB_WORKSPACE -and $full.StartsWith($env:GITHUB_WORKSPACE, [StringComparison]::OrdinalIgnoreCase)) {
            $rel = $full.Substring($env:GITHUB_WORKSPACE.Length).TrimStart('\', '/')
        } else {
            $rel = Split-Path -Leaf $full
        }
        $dest = Join-Path (Join-Path $stage 'files') $rel
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dest) | Out-Null
        if (Test-Path -LiteralPath $full -PathType Container) {
            Copy-Item -LiteralPath $full -Destination $dest -Recurse -Force
        } else {
            Copy-Item -LiteralPath $full -Destination $dest -Force
        }
    }
    # Installers and other big binaries are never part of the log bundle.
    Get-ChildItem -LiteralPath $stage -Recurse -File -Include *.msi, *.exe, *.dll, *.pdb, *.jar, *.lib, *.obj |
        Remove-Item -Force -ErrorAction SilentlyContinue
    New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
    $zip = Join-Path $env:RUNNER_TEMP "$Name.zip"
    $p7m = Join-Path $OutDir "$Name.zip.p7m"
    foreach ($f in @($zip, $p7m)) { if (Test-Path -LiteralPath $f) { Remove-Item -LiteralPath $f -Force } }
    try {
        [IO.Compression.ZipFile]::CreateFromDirectory($stage, $zip, [IO.Compression.CompressionLevel]::Optimal, $false)
        $openssl = Find-OpenSsl
        $errFile = Join-Path $env:RUNNER_TEMP "$Name-openssl.err"
        # RSA-OAEP key transport, AES-256 content encryption, DER output (build/decrypt-logs.sh reverses it).
        & $openssl cms -encrypt -binary -aes-256-cbc -outform DER -in $zip -out $p7m -recip $Cert -keyopt rsa_padding_mode:oaep 2> $errFile
        if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $p7m) -or (Get-Item -LiteralPath $p7m).Length -le 0) {
            if (Test-Path -LiteralPath $p7m) { Remove-Item -LiteralPath $p7m -Force }
            throw "openssl cms -encrypt failed (exit $LASTEXITCODE)"
        }
        return $p7m
    } finally {
        if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip -Force }
        Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue
    }
}

Export-ModuleMember -Function Get-LogDir, Write-Public, Add-PublicSummary, Assert-Exit, Invoke-Quiet, Get-JUnitTotals, Find-OpenSsl, Protect-Logs
