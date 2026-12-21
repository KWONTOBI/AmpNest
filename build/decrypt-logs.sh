#!/usr/bin/env bash
# Decrypts the encrypted log artifacts of a "Windows" workflow run of KWONTOBI/AmpNest on the owner's Mac.
#
#   build/decrypt-logs.sh <run-id>                # downloads the run's *-logs-encrypted artifacts with gh, then decrypts
#   build/decrypt-logs.sh <file.p7m|folder> ...   # decrypts .p7m files you already downloaded
#
# Output: ~/Downloads/AmpNest-build-logs/<name>/ (folder readable only by you). Nothing is uploaded anywhere.
# Key: ~/.ssh/ampnest_buildlog.key (made once on this Mac; never commit or share it). Override with
# AMPNEST_LOG_KEY=/path/to/key. The matching certificate is build/log-cert.pem in this repository.
set -euo pipefail

repo="KWONTOBI/AmpNest"
key="${AMPNEST_LOG_KEY:-$HOME/.ssh/ampnest_buildlog.key}"
out_root="${AMPNEST_LOG_OUT:-$HOME/Downloads/AmpNest-build-logs}"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cert="$here/log-cert.pem"

if [ "$#" -lt 1 ]; then
  sed -n '2,10p' "$0"
  exit 2
fi
[ -r "$key" ] || { echo "Key not found: $key" >&2; exit 1; }
[ -r "$cert" ] || { echo "Certificate not found: $cert" >&2; exit 1; }

# OpenSSL with the 'cms' command (Homebrew's openssl first; macOS's own LibreSSL may lack it).
openssl_bin=""
for c in /opt/homebrew/bin/openssl /usr/local/bin/openssl "$(command -v openssl || true)"; do
  if [ -n "$c" ] && [ -x "$c" ] && "$c" cms -help >/dev/null 2>&1; then openssl_bin="$c"; break; fi
done
[ -n "$openssl_bin" ] || { echo "No OpenSSL with 'cms' found. Install it with: brew install openssl" >&2; exit 1; }

umask 077
mkdir -p "$out_root"
chmod 700 "$out_root"

inputs=()
if [ "$#" -eq 1 ] && [[ "$1" =~ ^[0-9]+$ ]]; then
  run_id="$1"
  dl="$out_root/run-$run_id-encrypted"
  rm -rf "$dl"
  mkdir -p "$dl"
  echo "Downloading the encrypted log artifacts of run $run_id from $repo ..."
  gh run download "$run_id" -R "$repo" --pattern '*-logs-encrypted' --dir "$dl"
  inputs+=("$dl")
else
  inputs=("$@")
fi

files=()
for i in "${inputs[@]}"; do
  if [ -d "$i" ]; then
    while IFS= read -r -d '' f; do files+=("$f"); done < <(find "$i" -type f -name '*.p7m' -print0)
  elif [ -f "$i" ]; then
    files+=("$i")
  else
    echo "Not found: $i" >&2; exit 1
  fi
done
[ "${#files[@]}" -gt 0 ] || { echo "No .p7m files found." >&2; exit 1; }

for f in "${files[@]}"; do
  name="$(basename "$f")"
  name="${name%.p7m}"
  name="${name%.zip}"
  dest="$out_root/$name"
  zip="$out_root/$name.zip"
  rm -rf "$dest" "$zip"
  "$openssl_bin" cms -decrypt -binary -inform DER -in "$f" -inkey "$key" -recip "$cert" -out "$zip"
  mkdir -p "$dest"
  if command -v ditto >/dev/null 2>&1; then
    ditto -x -k "$zip" "$dest"   # keeps Korean (UTF-8) file names intact on macOS
  else
    unzip -q "$zip" -d "$dest"
  fi
  rm -f "$zip"
  echo "Decrypted: $dest"
done
