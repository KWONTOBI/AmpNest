# Build notes: the Windows build on this repository

This repository is public and holds no app source. The workflow `.github/workflows/windows.yml` ("Windows") builds
the AmpNest Windows installers (MSI and EXE) from the private source repository on GitHub's free hosted runners.

## How to run it

Nothing runs on its own. There are no push, pull request or schedule triggers; only people with write access to this
repository can start a run.

- On the website: **Actions** tab > **Windows** > **Run workflow**, choose the options, press **Run workflow**.
- From the Mac's terminal:

  ```
  gh workflow run windows.yml -R KWONTOBI/AmpNest -f mode=installer
  gh workflow run windows.yml -R KWONTOBI/AmpNest -f mode=draft-release -f version=1.0.95
  gh run list -R KWONTOBI/AmpNest --workflow windows.yml     # see the run and its id
  gh run download <run-id> -R KWONTOBI/AmpNest -n AmpNest-windows-installers   # get the installers
  ```

Options:

| Option | Default | Meaning |
|---|---|---|
| `source_ref` | `windows-port` | Branch, tag or commit of the private source to build |
| `mode` | `installer` | `test`, `installer` or `draft-release` (below) |
| `version` | empty | Optional safety check: when set (for example `1.0.95`), the run stops unless the source builds exactly this version |

| Mode | What it does | Time (about) |
|---|---|---|
| `test` | Engine build with its unit tests, engine checks, desktop unit tests. No installers. | 15 min |
| `installer` | `test` + app image, MSI + EXE, package checks, screenshots, self-tests, smoke tests, `SHA256SUMS-windows.txt`, and an install / upgrade / uninstall test on a second clean Windows runner. Installers are kept as a run artifact for 2 days. | 30 min |
| `draft-release` | `installer` + a **draft** release `AmpNest <version>` (tag `v<version>`) in this repository with the MSI, the EXE and `SHA256SUMS-windows.txt`. A draft is visible only to people with write access. The owner reads it and presses **Publish release**. | 30 min |

Cost: GitHub-hosted standard runners are free for public repositories, so every mode costs nothing. The private
repositories' GitHub Actions stay turned off; this workflow uses none of their minutes.

The installers are not code-signed yet (no certificate), so Windows SmartScreen shows a warning; the draft release
notes say so. The Mac app ships through the App Store, so there is no macOS build here. Testing on real hardware is
still done by hand on the Boot Camp Windows MacBook.

## What stays private

- **Source code**: only in `KWONTOBI/twoplusone-android`. Each run checks it out into `./src` with a deploy key that
  can only read that one repository (secret `AMPNEST_SRC_DEPLOY_KEY`). The key is never printed and is removed from the
  runner's git settings after the checkout. Runs started from a fork cannot see secrets.
- **Logs**: logs of a public repository can be read by anyone, and compiler warnings, test failures and the build
  scripts quote the source. So every build and test command writes its output only to log files
  (`build/windows/AmpNestCi.psm1`); the visible log shows just the step name, ok / FAILED, counts and times. The log
  files, test reports, screenshots and self-test results are zipped and **encrypted** (OpenSSL CMS, AES-256, RSA-OAEP)
  for the certificate `build/log-cert.pem` before upload (artifacts `*-logs-encrypted`, kept 3 days). The matching
  private key exists only on the owner's Mac.
- **No caches** are saved (a cache in a public repository could be read by other workflow runs), and the source and
  build folders are never uploaded.
- Visible in public logs anyway: this workflow, the scripts in `build/`, the private repository's name, its branch
  names and the commit id being built (printed by `actions/checkout`), the app version, test counts, and the installer
  file names, sizes and SHA-256 values.

## Reading the encrypted logs (on the Mac)

```
cd ~/Documents/AmpNest/public-repo
build/decrypt-logs.sh <run-id>
```

It downloads the run's encrypted log artifacts with `gh`, decrypts them with `~/.ssh/ampnest_buildlog.key` and unpacks
them into `~/Downloads/AmpNest-build-logs/` (readable only by you). It needs Homebrew's `openssl` (`brew install openssl`).

If that key is ever lost, old logs cannot be opened. Make a new pair and commit only the new certificate:

```
openssl req -x509 -newkey rsa:3072 -nodes -days 3650 -subj "/CN=AmpNest build logs" \
  -keyout ~/.ssh/ampnest_buildlog.key -out build/log-cert.pem
chmod 600 ~/.ssh/ampnest_buildlog.key
```

## The deploy key (one-time setup, done by the owner)

- Public half: added to `KWONTOBI/twoplusone-android` as a **read-only** deploy key titled
  "AmpNest public build (read-only)" (no write access).
- Private half: stored as the Actions secret `AMPNEST_SRC_DEPLOY_KEY` of this repository.
- To check or remove it: `gh repo deploy-key list -R KWONTOBI/twoplusone-android` and
  `gh repo deploy-key delete <id> -R KWONTOBI/twoplusone-android`. Removing it stops all builds here at once.
- Suggested repository setting (Settings > Actions > General): "Require approval for all outside collaborators" for
  workflows from fork pull requests.
- Owner command (Mac Terminal; chained with `&&`, so a missing file stops it with a message and does not close the window):

```
ls -l ~/.ssh/ampnest_src_deploy ~/.ssh/ampnest_src_deploy.pub \
  && gh repo deploy-key add ~/.ssh/ampnest_src_deploy.pub -R KWONTOBI/twoplusone-android --title "AmpNest public build (read-only)" \
  && gh secret set AMPNEST_SRC_DEPLOY_KEY -R KWONTOBI/AmpNest < ~/.ssh/ampnest_src_deploy \
  || echo "deploy key setup did not finish (see the message above)"
gh repo deploy-key list -R KWONTOBI/twoplusone-android
gh secret list -R KWONTOBI/AmpNest
```

## Optional secret: Google Drive backup on Windows

- `AMPNEST_GOOGLE_DESKTOP_CLIENT_SECRET`: the desktop OAuth client secret from Google Cloud. Without it the Windows
  installer still builds, but the app shows Drive backup as "not set up". The run prints only "yes" or "no".
- Set it after Google Cloud gives it: `gh secret set AMPNEST_GOOGLE_DESKTOP_CLIENT_SECRET -R KWONTOBI/AmpNest`
  (paste the value when asked; it is not shown).
- The client IDs themselves live in the private source (iOS `GoogleDriveConfig`, Kotlin `sync/google_oauth.json`).
  Until they are filled in, the pages say Drive backup is "being prepared".

## Release rules

- Every Android APK must be signed with the same release key, kept only on the owner's Mac. Then installing a newer
  APK over the old one keeps presets and settings, as the Support page says. If the key ever changes, the Support page
  must tell users to export presets, uninstall and reinstall.
- Google verification: when Google Cloud asks to verify the site, add the `google<token>.html` file that Search Console
  gives to `docs/` (it is not a secret), push, verify, then enter https://kwontobi.github.io/AmpNest/,
  `/privacy.html` and `/terms.html` on the OAuth consent screen.
- Commit only with the GitHub noreply address (`356420364+KWONTOBI@users.noreply.github.com`, set in this clone's
  git config). Never push a commit whose author or committer is a personal email address.

---

## 한국어 요약

- 이 저장소는 공개 저장소이고, 앱 코드는 들어 있지 않습니다. **Windows** 자동 빌드가 비공개 저장소의 코드를 잠깐 읽어서
  윈도우 설치 파일(MSI, EXE)을 만듭니다. 공개 저장소라서 **무료**입니다. 비공개 저장소의 자동 빌드는 계속 꺼 둡니다.
- 저절로 돌지 않습니다. 직접 누를 때만 돌아갑니다: [Actions] > [Windows] > [Run workflow].
  - `test`: 시험만 (약 15분) · `installer`: 설치 파일까지 (약 30분, 2일 보관) · `draft-release`: 설치 파일 + **초안** 릴리스.
    초안은 사장님만 보입니다. 확인한 뒤 [Publish release]를 눌러야 공개됩니다.
- 기록(로그)은 누구나 볼 수 있는 곳이라서, 자세한 내용은 **암호화**해서 올립니다. 이 맥에서만 열 수 있습니다:
  `build/decrypt-logs.sh <실행 번호>`
- 비공개 코드를 읽는 열쇠는 **읽기 전용**입니다. 이 열쇠로는 코드를 바꿀 수 없습니다.
- 아직 코드 서명이 없어서 윈도우가 경고를 보일 수 있습니다. 실제 기기 확인은 지금처럼 Boot Camp 맥북에서 합니다.
- 구글 드라이브 백업(Windows)용 비밀값 `AMPNEST_GOOGLE_DESKTOP_CLIENT_SECRET`은 선택입니다. 없으면 설치 파일은 만들어지지만 앱에서 드라이브 백업이 '설정 안 됨'으로 보입니다.
- Android APK는 항상 같은 서명 열쇠(이 맥에만 있음)로 서명합니다. 그래야 새 버전을 덮어 설치해도 프리셋과 설정이 남습니다.
- 모르는 것은 Claude에게 한국어로 물어보세요. 예: "윈도우 설치 파일 만들어줘"
