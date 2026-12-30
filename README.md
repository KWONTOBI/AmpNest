# AmpNest

**English** · [한국어](#한국어) · [日本語](#日本語) · [简体中文](#简体中文) · [Español](#español)

AmpNest is a guitar amp and effects app for iPhone, iPad, Mac, Android and Windows: neural amp models (NAM, RTNeural), cabinet IRs, effects, parallel chains, tuner, looper, a drum and bass backing band (My Team), scores, setlists and MIDI.

No amp model is included: load your own file or get one from TONE3000. Cabinets are built in.

This repository holds the **downloads** (in [Releases](https://github.com/KWONTOBI/AmpNest/releases)), the **website** (the `docs` folder, published with GitHub Pages) and the build workflow. **It does not contain the app's source code.**

- Website: <https://kwontobi.github.io/AmpNest/>
- [Privacy Policy](https://kwontobi.github.io/AmpNest/privacy.html) · [Terms of Use](https://kwontobi.github.io/AmpNest/terms.html) · [Support](https://kwontobi.github.io/AmpNest/support.html)
- Questions and bug reports: [Issues](https://github.com/KWONTOBI/AmpNest/issues)

## Download

<!-- RELEASE DAY: in the table, "App Store – coming soon" becomes [App Store](APP_STORE_ADDRESS) -->

| Platform | Where |
|---|---|
| iPhone, iPad, Mac | App Store – coming soon (one app for all three) |
| Android 8.0 or later (64-bit ARM device) | `.apk` file in [Releases](https://github.com/KWONTOBI/AmpNest/releases) |
| Windows 10 / 11 (64-bit) | `.msi` (recommended) or `.exe` in [Releases](https://github.com/KWONTOBI/AmpNest/releases) |

AmpNest is not on Google Play. Download the Android and Windows files only from this repository's Releases page.

## Install on Android

1. On your phone or tablet, open [Releases](https://github.com/KWONTOBI/AmpNest/releases) and download the `.apk` file from the newest release.
2. Open the file. If Android says your browser or Files app may not install unknown apps, tap **Settings**, turn on **Allow from this source**, and go back.
3. Tap **Install**. If Google Play Protect warns you, install only if the file came from this Releases page.
4. You can turn **Allow from this source** off again afterwards.

## Install on Windows

1. Download `AmpNest-<version>.msi` from [Releases](https://github.com/KWONTOBI/AmpNest/releases) and double-click it.
2. The installer is not code-signed yet, so SmartScreen may show "Windows protected your PC". Click **More info**, then **Run anyway** (only for a file from this Releases page).
3. A small window shows progress and closes by itself. AmpNest is then in the Start menu and on the desktop. No administrator rights are needed.
4. If Windows says "This app has been blocked" with no Run button, Smart App Control is on and blocks unsigned apps. We do not recommend turning it off; a signed version is planned.
5. No guitar sound? Turn on **Let desktop apps access your microphone** in Settings > Privacy & security > Microphone, then restart AmpNest.

To update, install the newer file over the old one. Your presets and settings are kept.

## Check the SHA-256 value

Each release has the SHA-256 value of every file in `SHA256SUMS-android.txt` and `SHA256SUMS-windows.txt`. Your file's value must match exactly. Replace the file name with yours.

Windows (PowerShell):

```powershell
Get-FileHash .\AmpNest-<version>.msi -Algorithm SHA256
```

macOS (Terminal):

```sh
shasum -a 256 ~/Downloads/AmpNest-<version>.apk
```

If the values differ, do not install the file. Download it again from Releases.

## Privacy in short

The developer collects no personal data: no account, no developer servers, no analytics, no ads, no tracking. Nothing is sent to the developer. What you make is kept on your device; your device's own backup (iCloud or Google), if it is on, can include it. Google Drive backup is optional and goes only to a hidden app folder in your own Drive. Details: [Privacy Policy](https://kwontobi.github.io/AmpNest/privacy.html).

## Support

Read the [Support page](https://kwontobi.github.io/AmpNest/support.html) first. To report a bug, open an [issue](https://github.com/KWONTOBI/AmpNest/issues) with the app version, platform, device and OS version, audio interface, and the steps to reproduce. Issues are public: never post passwords, sign-in codes, tokens, email addresses or other personal information.

---

## 한국어

AmpNest는 iPhone, iPad, Mac, Android, Windows에서 쓰는 기타 앰프·이펙트 앱입니다. 신경망 앰프 모델(NAM, RTNeural), 캐비닛 IR, 이펙트, 병렬 체인, 튜너, 루퍼, 드럼·베이스 반주 밴드(마이팀), 악보, 셋리스트, MIDI를 지원합니다.

앰프 모델은 들어 있지 않습니다. 가지고 있는 파일을 불러오거나 TONE3000에서 받으세요. 캐비닛은 내장되어 있습니다.

이 저장소에는 **내려받기 파일**([Releases](https://github.com/KWONTOBI/AmpNest/releases)), **웹사이트**(`docs` 폴더, GitHub Pages로 공개), 빌드 작업 설정이 있습니다. **앱의 소스 코드는 들어 있지 않습니다.**

- 웹사이트: <https://kwontobi.github.io/AmpNest/>
- [개인정보 처리방침](https://kwontobi.github.io/AmpNest/privacy.html#ko) · [이용약관](https://kwontobi.github.io/AmpNest/terms.html#ko) · [지원](https://kwontobi.github.io/AmpNest/support.html#ko)
- 문의·버그 신고: [Issues](https://github.com/KWONTOBI/AmpNest/issues)

### 내려받기

<!-- RELEASE DAY: in the table, "App Store – 곧 나옵니다" becomes [App Store](APP_STORE_ADDRESS) -->

| 플랫폼 | 받는 곳 |
|---|---|
| iPhone, iPad, Mac | App Store – 곧 나옵니다 (앱 하나로 세 기기 모두) |
| Android 8.0 이상 (64비트 ARM 기기) | [Releases](https://github.com/KWONTOBI/AmpNest/releases)의 `.apk` 파일 |
| Windows 10 / 11 (64비트) | [Releases](https://github.com/KWONTOBI/AmpNest/releases)의 `.msi`(권장) 또는 `.exe` |

AmpNest는 Google Play에 없습니다. Android와 Windows 파일은 이 저장소의 Releases 페이지에서만 받으세요.

### Android에 설치

1. 휴대폰이나 태블릿에서 [Releases](https://github.com/KWONTOBI/AmpNest/releases)를 열고 가장 새 버전의 `.apk` 파일을 받습니다.
2. 파일을 엽니다. 브라우저나 파일 앱이 '출처를 알 수 없는 앱'을 설치할 수 없다고 나오면 **설정**을 누르고 **이 출처 허용**을 켠 뒤 돌아갑니다.
3. **설치**를 누릅니다. Google Play 프로텍트 경고가 나오면, 이 Releases 페이지에서 받은 파일일 때만 설치하세요.
4. 설치 후 **이 출처 허용**은 다시 꺼도 됩니다.

### Windows에 설치

1. [Releases](https://github.com/KWONTOBI/AmpNest/releases)에서 `AmpNest-<버전>.msi`를 받아 두 번 누릅니다.
2. 설치 파일에 아직 코드 서명이 없어서 "Windows의 PC 보호" 창이 나올 수 있습니다. **추가 정보**를 누르고 **실행**을 누르세요(이 Releases 페이지에서 받은 파일일 때만).
3. 작은 창에 진행 막대가 나왔다가 저절로 닫힙니다. 그러면 시작 메뉴와 바탕화면에 AmpNest가 생깁니다. 관리자 권한은 필요 없습니다.
4. "이 앱이 차단되었습니다"가 나오고 [실행] 버튼이 없으면 '스마트 앱 컨트롤'이 서명 없는 앱을 막고 있는 것입니다. 끄는 것은 권하지 않으며, 서명된 버전을 준비하고 있습니다.
5. 기타 소리가 안 들어오면 설정 > 개인 정보 및 보안 > 마이크에서 **데스크톱 앱이 마이크에 액세스하도록 허용**을 켜고 AmpNest를 다시 켜세요.

업데이트는 새 파일을 기존 앱 위에 설치하면 됩니다. 프리셋과 설정은 그대로 남습니다.

### SHA-256 값 확인

각 릴리스의 `SHA256SUMS-android.txt`와 `SHA256SUMS-windows.txt`에 모든 파일의 SHA-256 값이 적혀 있습니다. 내 파일의 값과 완전히 같아야 합니다. 파일 이름은 내 파일 이름으로 바꾸세요.

Windows (PowerShell):

```powershell
Get-FileHash .\AmpNest-<version>.msi -Algorithm SHA256
```

macOS (터미널):

```sh
shasum -a 256 ~/Downloads/AmpNest-<version>.apk
```

값이 다르면 설치하지 말고 Releases에서 다시 받으세요.

### 개인정보 요약

개발자는 개인정보를 수집하지 않습니다. 회원 가입, 개발자 서버, 분석, 광고, 추적이 없습니다. 개발자에게 보내는 것은 없습니다. 만든 것은 기기 안에 저장되며, 기기 자체의 백업(iCloud, Google)이 켜져 있으면 그 백업에도 들어갈 수 있습니다. Google Drive 백업은 선택 기능이며, 사용자 본인 Drive의 앱 전용 숨김 폴더에만 저장됩니다. 자세한 내용: [개인정보 처리방침](https://kwontobi.github.io/AmpNest/privacy.html#ko).

### 지원

먼저 [지원 페이지](https://kwontobi.github.io/AmpNest/support.html#ko)를 읽어 주세요. 버그는 [이슈](https://github.com/KWONTOBI/AmpNest/issues)로 알려 주시고, 앱 버전, 플랫폼, 기기와 운영체제 버전, 오디오 인터페이스, 문제가 생기는 순서를 적어 주세요. Issues는 공개되므로 비밀번호, 로그인 코드, 토큰, 이메일 주소 같은 개인정보는 절대 올리지 마세요.

---

## 日本語

AmpNest は iPhone、iPad、Mac、Android、Windows で使えるギターアンプ・エフェクトアプリです。ニューラルアンプモデル（NAM、RTNeural）、キャビネット IR、エフェクト、パラレルチェーン、チューナー、ルーパー、ドラムとベースの伴奏バンド（マイチーム）、楽譜、セットリスト、MIDI に対応しています。

アンプモデルは付属していません。お持ちのファイルを読み込むか、TONE3000 で入手してください。キャビネットは内蔵されています。

このリポジトリには**ダウンロードファイル**（[Releases](https://github.com/KWONTOBI/AmpNest/releases)）、**ウェブサイト**（`docs` フォルダ、GitHub Pages で公開）、ビルド用のワークフローがあります。**アプリのソースコードは含まれていません。**

- ウェブサイト：<https://kwontobi.github.io/AmpNest/>
- [プライバシーポリシー](https://kwontobi.github.io/AmpNest/privacy.html#ja) · [利用規約](https://kwontobi.github.io/AmpNest/terms.html#ja) · [サポート](https://kwontobi.github.io/AmpNest/support.html#ja)
- お問い合わせ・不具合報告：[Issues](https://github.com/KWONTOBI/AmpNest/issues)

### ダウンロード

<!-- RELEASE DAY: in the table, "App Store – 近日公開" becomes [App Store](APP_STORE_ADDRESS) -->

| プラットフォーム | 入手先 |
|---|---|
| iPhone、iPad、Mac | App Store – 近日公開（1 つのアプリで 3 つの端末に対応） |
| Android 8.0 以降（64 ビット ARM 端末） | [Releases](https://github.com/KWONTOBI/AmpNest/releases) の `.apk` ファイル |
| Windows 10 / 11（64 ビット） | [Releases](https://github.com/KWONTOBI/AmpNest/releases) の `.msi`（推奨）または `.exe` |

AmpNest は Google Play では配布していません。Android と Windows のファイルは、このリポジトリの Releases ページからのみ入手してください。

### Android へのインストール

1. スマートフォンまたはタブレットで [Releases](https://github.com/KWONTOBI/AmpNest/releases) を開き、最新リリースの `.apk` ファイルをダウンロードします。
2. ファイルを開きます。ブラウザやファイルアプリに「不明なアプリ」をインストールする権限がないと表示されたら、**設定**をタップして**この提供元のアプリを許可**をオンにし、戻ります。
3. **インストール**をタップします。Google Play プロテクトの警告が出た場合は、この Releases ページから入手したファイルのときだけインストールしてください。
4. インストール後は**この提供元のアプリを許可**をオフに戻してもかまいません。

### Windows へのインストール

1. [Releases](https://github.com/KWONTOBI/AmpNest/releases) から `AmpNest-<バージョン>.msi` をダウンロードし、ダブルクリックします。
2. インストーラーにはまだコード署名がないため、「Windows によって PC が保護されました」と表示されることがあります。**詳細情報**、続けて**実行**をクリックしてください（この Releases ページから入手したファイルのときだけ）。
3. 小さなウィンドウに進行状況が表示され、自動で閉じます。これでスタートメニューとデスクトップに AmpNest が追加されます。管理者権限は不要です。
4. 「このアプリはブロックされました」と表示され［実行］ボタンがない場合は、スマート アプリ コントロールが署名のないアプリをブロックしています。オフにすることはおすすめしません。署名付きバージョンを準備中です。
5. ギターの音が入らない場合は、設定 > プライバシーとセキュリティ > マイク で**デスクトップ アプリがマイクにアクセスできるようにする**をオンにし、AmpNest を再起動してください。

アップデートは、新しいファイルを今のアプリの上からインストールするだけです。プリセットと設定はそのまま残ります。

### SHA-256 値の確認

各リリースの `SHA256SUMS-android.txt` と `SHA256SUMS-windows.txt` に、すべてのファイルの SHA-256 値が記載されています。お手元のファイルの値と完全に一致する必要があります。ファイル名はお手元のものに置き換えてください。

Windows（PowerShell）：

```powershell
Get-FileHash .\AmpNest-<version>.msi -Algorithm SHA256
```

macOS（ターミナル）：

```sh
shasum -a 256 ~/Downloads/AmpNest-<version>.apk
```

値が違う場合はインストールせず、Releases からもう一度ダウンロードしてください。

### プライバシーの概要

開発者は個人データを収集しません。アカウント、開発者のサーバー、分析、広告、トラッキングはありません。開発者に送られるものはありません。作ったものは端末に保存され、端末本体のバックアップ（iCloud、Google）がオンになっていると、そのバックアップにも含まれることがあります。Google ドライブのバックアップは任意で、ご自身のドライブ内のアプリ専用の非表示フォルダにだけ保存されます。詳しくは[プライバシーポリシー](https://kwontobi.github.io/AmpNest/privacy.html#ja)をご覧ください。

### サポート

まず[サポートページ](https://kwontobi.github.io/AmpNest/support.html#ja)をお読みください。不具合は [Issue](https://github.com/KWONTOBI/AmpNest/issues) で、アプリのバージョン、プラットフォーム、端末と OS のバージョン、オーディオインターフェース、再現手順を添えてお知らせください。Issues は公開されるため、パスワード、ログインコード、トークン、メールアドレスなどの個人情報は絶対に書かないでください。

---

## 简体中文

AmpNest 是一款适用于 iPhone、iPad、Mac、Android 和 Windows 的吉他音箱与效果器应用：神经网络音箱模型（NAM、RTNeural）、箱体 IR、效果器、并联效果链、调音器、循环录音、鼓与贝斯伴奏乐队（我的乐队）、乐谱、歌单和 MIDI。

应用不附带音箱模型：请载入你自己的文件，或从 TONE3000 获取。箱体已内置。

本仓库包含**下载文件**（见 [Releases](https://github.com/KWONTOBI/AmpNest/releases)）、**网站**（`docs` 文件夹，通过 GitHub Pages 发布）以及构建工作流。**本仓库不包含应用的源代码。**

- 网站：<https://kwontobi.github.io/AmpNest/>
- [隐私政策](https://kwontobi.github.io/AmpNest/privacy.html#zh-Hans) · [使用条款](https://kwontobi.github.io/AmpNest/terms.html#zh-Hans) · [支持](https://kwontobi.github.io/AmpNest/support.html#zh-Hans)
- 问题与错误报告：[Issues](https://github.com/KWONTOBI/AmpNest/issues)

### 下载

<!-- RELEASE DAY: in the table, "App Store – 即将推出" becomes [App Store](APP_STORE_ADDRESS) -->

| 平台 | 获取位置 |
|---|---|
| iPhone、iPad、Mac | App Store – 即将推出（一个应用用于三种设备） |
| Android 8.0 或更高版本（64 位 ARM 设备） | [Releases](https://github.com/KWONTOBI/AmpNest/releases) 中的 `.apk` 文件 |
| Windows 10 / 11（64 位） | [Releases](https://github.com/KWONTOBI/AmpNest/releases) 中的 `.msi`（推荐）或 `.exe` |

AmpNest 未在 Google Play 上架。请只从本仓库的 Releases 页面下载 Android 和 Windows 文件。

### 在 Android 上安装

1. 在手机或平板上打开 [Releases](https://github.com/KWONTOBI/AmpNest/releases)，下载最新版本中的 `.apk` 文件。
2. 打开该文件。如果 Android 提示浏览器或文件应用不允许安装未知应用，请点按**设置**，开启**允许来自此来源的应用**，然后返回。
3. 点按**安装**。如果 Google Play 保护机制发出警告，只有在文件来自本 Releases 页面时才安装。
4. 安装后可以再次关闭**允许来自此来源的应用**。

### 在 Windows 上安装

1. 从 [Releases](https://github.com/KWONTOBI/AmpNest/releases) 下载 `AmpNest-<版本>.msi` 并双击。
2. 安装程序目前还没有代码签名，SmartScreen 可能会显示“Windows 已保护你的电脑”。请点击**更多信息**，再点击**仍要运行**（仅限来自本 Releases 页面的文件）。
3. 一个小窗口会显示进度并自动关闭。之后“开始”菜单和桌面上就会出现 AmpNest。不需要管理员权限。
4. 如果 Windows 提示“此应用已被阻止”且没有“运行”按钮，说明“智能应用控制”正在阻止未签名的应用。我们不建议关闭它；签名版本正在准备中。
5. 没有吉他声音？请在 设置 > 隐私和安全性 > 麦克风 中开启**允许桌面应用访问你的麦克风**，然后重新启动 AmpNest。

更新时，只需把新文件覆盖安装到旧版本上。预设和设置会保留。

### 核对 SHA-256 值

每个发布版本的 `SHA256SUMS-android.txt` 和 `SHA256SUMS-windows.txt` 中列出了所有文件的 SHA-256 值。你的文件的值必须完全一致。请把文件名换成你的文件名。

Windows（PowerShell）：

```powershell
Get-FileHash .\AmpNest-<version>.msi -Algorithm SHA256
```

macOS（终端）：

```sh
shasum -a 256 ~/Downloads/AmpNest-<version>.apk
```

如果数值不同，请不要安装，并从 Releases 重新下载。

### 隐私简介

开发者不收集任何个人数据：没有账号、没有开发者服务器、没有分析、没有广告、没有跟踪。不会向开发者发送任何内容。你创建的内容保存在你的设备上；如果设备自身的备份（iCloud 或 Google）已开启，其中也可能包含这些内容。Google 云端硬盘备份是可选的，只保存到你自己云端硬盘中本应用专用的隐藏文件夹。详情请见[隐私政策](https://kwontobi.github.io/AmpNest/privacy.html#zh-Hans)。

### 支持

请先阅读[支持页面](https://kwontobi.github.io/AmpNest/support.html#zh-Hans)。报告错误时，请新建一个 [Issue](https://github.com/KWONTOBI/AmpNest/issues)，写明应用版本、平台、设备和操作系统版本、音频接口以及重现步骤。Issues 是公开的：切勿发布密码、登录验证码、令牌、电子邮件地址或其他个人信息。

---

## Español

AmpNest es una app de amplificador y efectos para guitarra en iPhone, iPad, Mac, Android y Windows: modelos neuronales de amplificador (NAM, RTNeural), IR de caja, efectos, cadenas en paralelo, afinador, looper, una banda de batería y bajo (Mi Banda), partituras, setlists y MIDI.

No incluye modelos de amplificador: carga tu propio archivo o consigue uno en TONE3000. Las cajas están integradas.

Este repositorio contiene las **descargas** (en [Releases](https://github.com/KWONTOBI/AmpNest/releases)), el **sitio web** (la carpeta `docs`, publicada con GitHub Pages) y el flujo de compilación. **No contiene el código fuente de la app.**

- Sitio web: <https://kwontobi.github.io/AmpNest/>
- [Política de privacidad](https://kwontobi.github.io/AmpNest/privacy.html#es) · [Términos de uso](https://kwontobi.github.io/AmpNest/terms.html#es) · [Soporte](https://kwontobi.github.io/AmpNest/support.html#es)
- Preguntas e informes de errores: [Issues](https://github.com/KWONTOBI/AmpNest/issues)

### Descargar

<!-- RELEASE DAY: in the table, "App Store – próximamente" becomes [App Store](APP_STORE_ADDRESS) -->

| Plataforma | Dónde |
|---|---|
| iPhone, iPad, Mac | App Store – próximamente (una sola app para los tres) |
| Android 8.0 o posterior (dispositivo ARM de 64 bits) | Archivo `.apk` en [Releases](https://github.com/KWONTOBI/AmpNest/releases) |
| Windows 10 / 11 (64 bits) | `.msi` (recomendado) o `.exe` en [Releases](https://github.com/KWONTOBI/AmpNest/releases) |

AmpNest no está en Google Play. Descarga los archivos de Android y Windows solo desde la página de Releases de este repositorio.

### Instalar en Android

1. En tu teléfono o tableta, abre [Releases](https://github.com/KWONTOBI/AmpNest/releases) y descarga el archivo `.apk` de la versión más reciente.
2. Abre el archivo. Si Android indica que tu navegador o la app Archivos no puede instalar apps desconocidas, toca **Ajustes**, activa **Permitir de esta fuente** y vuelve atrás.
3. Toca **Instalar**. Si Google Play Protect muestra un aviso, instala solo si el archivo viene de esta página de Releases.
4. Después puedes volver a desactivar **Permitir de esta fuente**.

### Instalar en Windows

1. Descarga `AmpNest-<versión>.msi` de [Releases](https://github.com/KWONTOBI/AmpNest/releases) y haz doble clic.
2. El instalador aún no tiene firma de código, así que SmartScreen puede mostrar «Windows protegió su PC». Haz clic en **Más información** y luego en **Ejecutar de todas formas** (solo con un archivo de esta página de Releases).
3. Una pequeña ventana muestra el progreso y se cierra sola. AmpNest aparece entonces en el menú Inicio y en el escritorio. No se necesitan permisos de administrador.
4. Si Windows dice «Esta aplicación se ha bloqueado» sin botón Ejecutar, el Control inteligente de aplicaciones está bloqueando las apps sin firma. No recomendamos desactivarlo; está prevista una versión firmada.
5. ¿No suena la guitarra? Activa **Permitir que las aplicaciones de escritorio accedan al micrófono** en Configuración > Privacidad y seguridad > Micrófono y reinicia AmpNest.

Para actualizar, instala el archivo nuevo encima del anterior. Tus presets y ajustes se conservan.

### Comprobar el valor SHA-256

Cada versión publicada indica el valor SHA-256 de cada archivo en `SHA256SUMS-android.txt` y `SHA256SUMS-windows.txt`. El valor de tu archivo debe coincidir exactamente. Cambia el nombre del archivo por el tuyo.

Windows (PowerShell):

```powershell
Get-FileHash .\AmpNest-<version>.msi -Algorithm SHA256
```

macOS (Terminal):

```sh
shasum -a 256 ~/Downloads/AmpNest-<version>.apk
```

Si los valores no coinciden, no instales el archivo. Descárgalo de nuevo desde Releases.

### Privacidad en resumen

El desarrollador no recopila datos personales: no hay cuenta, ni servidores del desarrollador, ni analítica, ni anuncios, ni rastreo. No se envía nada al desarrollador. Lo que creas se guarda en tu dispositivo; si está activada la copia de seguridad del propio dispositivo (iCloud o Google), puede incluirlo. La copia de seguridad en Google Drive es opcional y va solo a una carpeta oculta de la app en tu propio Drive. Detalles: [Política de privacidad](https://kwontobi.github.io/AmpNest/privacy.html#es).

### Soporte

Lee primero la [página de soporte](https://kwontobi.github.io/AmpNest/support.html#es). Para informar de un error, abre un [issue](https://github.com/KWONTOBI/AmpNest/issues) con la versión de la app, la plataforma, el dispositivo y la versión del sistema operativo, la interfaz de audio y los pasos para reproducirlo. Los issues son públicos: nunca publiques contraseñas, códigos de inicio de sesión, tokens, direcciones de correo electrónico u otros datos personales.

---

If a translation differs from the English text, the English text prevails.
