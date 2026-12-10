<div align="center">

[简体中文](README.md) · [English](README.en.md) · **日本語**

<img src="Assets/AppIcon/AppIcon-1024.png" width="128" alt="Snug アイコン">

# Snug

**Make Your Remote Mac Native on Any Device**

リモート Mac の表示と操作を強化<br>デバイスごとに専用の画面 · タッチとデスクトップの 2 つのモード · App ライブラリ

<p>対応リモートアプリ<br><a href="https://uuyc.163.com/"><img src="https://dl.zephyrxiang.com/snug/media/remote-uu.7b92201d.png" width="40" align="absmiddle" alt=""> <b>UU远程</b></a>&emsp;&emsp;<a href="https://github.com/kunkundi/crossdesk"><img src="https://dl.zephyrxiang.com/snug/media/remote-crossdesk.0ffdb226.png" width="40" align="absmiddle" alt=""> <b>CrossDesk</b></a>&emsp;&emsp;<a href="https://www.asklink.com"><img src="https://dl.zephyrxiang.com/snug/media/remote-asklink.3cf3e6ce.png" width="40" align="absmiddle" alt=""> <b>AskLink</b></a>&emsp;&emsp;<a href="https://github.com/rustdesk/rustdesk"><img src="https://dl.zephyrxiang.com/snug/media/remote-rustdesk.a7c33629.png" width="40" align="absmiddle" alt=""> <b>RustDesk</b></a> <sub>セルフホスト</sub>&emsp;&emsp;<a href="https://www.todesk.com"><img src="https://dl.zephyrxiang.com/snug/media/remote-todesk.266ebfad.png" width="40" align="absmiddle" alt=""> <b>ToDesk</b></a>&emsp;&emsp;<a href="https://github.com/skyvense/snug-sunlogin"><img src="https://dl.zephyrxiang.com/snug/media/remote-sunlogin.2d91a469.png" width="40" align="absmiddle" alt=""> <b>向日葵</b></a></p>

[![Latest release](https://img.shields.io/github/v/release/zephyr4123/snug?label=release&color=blue)](https://github.com/zephyr4123/snug/releases/latest) ![Apple Silicon · Intel](https://img.shields.io/badge/Apple%20Silicon%20%C2%B7%20Intel-Universal-success) ![macOS 14+](https://img.shields.io/badge/macOS-14%2B-blue) ![Notarized](https://img.shields.io/badge/Apple-Notarized-black?logo=apple) [![License MIT](https://img.shields.io/badge/License-MIT-green)](LICENSE)

<p>
  <a href="https://trendshift.io/repositories/355549?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-355549" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/355549/daily?language=Swift" alt="Trendshift · Swift #1 Repository Of The Day" width="250" height="55"></a>
  <a href="https://trendshift.io/repositories/355549?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-355549" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/355549/weekly?language=Swift" alt="Trendshift · Swift #1 Repository Of The Week" width="250" height="55"></a>
  <a href="https://trendshift.io/repositories/355549?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-355549" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/355549/daily" alt="Trendshift #21 Repository Of The Day" width="250" height="55"></a>
</p>

[ダウンロード](#download) · [クイックスタート](#quick-start) · [専用の画面](#screens) · [2 つのモード](#modes) · [タッチモード](#touch) · [デスクトップモード](#desktop) · [比較](#compare) · [制限事項](#limits) · [開発](#development)

<br>

<img src="https://dl.zephyrxiang.com/snug/media/hero-architecture.e4ceb0af.png" width="92%" alt="図：Snug はスマートフォン・タブレット・コンピュータそれぞれのために Mac 上に画面を作成し、リモートデスクトップアプリを通じて各デバイスいっぱいに表示します">
<p><sub>▶ <a href="https://dl.zephyrxiang.com/snug/media/phone-demo.a97e46d1.mp4">HD デモ動画を見る</a></sub></p>

</div>

<img src="https://dl.zephyrxiang.com/snug/media/notice-banner-ja.36741da8.png" width="100%" alt="お知らせ">

| 日付 | お知らせ |
| :--- | :--- |
| **2026‑12‑09** | 🆕 **ToDesk に対応**：中国で広く使われているリモートデスクトップアプリ [ToDesk](https://www.todesk.com) に対応しました。iPhone の実機と Android エミュレーターで全工程を実測済みです。画面は接続時に自動で作成され、画面と App ライブラリは UU远程 と同じように使えます。画面の詳細で「适配远控」（合わせるリモート）を ToDesk に設定します。スマートフォン側は 1 本指のスワイプを表示の移動に使うため、スクロールは約 0.5 秒長押ししてからドラッグします（[ネイティブなジェスチャー](#ネイティブなジェスチャー)を参照）。初めて使うときは[クイックスタート](#quick-start)を参照。 |
| **2026‑12‑05** | ✨ **合わせるリモート · CrossDesk 1.7.8**：スマートフォン・タブレット画面で「适配远控」（合わせるリモート）を選べるようになりました。縦横比を選んだリモートアプリの表示領域に合わせ、CrossDesk、AskLink、RustDesk で縦向きの上下に大きな黒帯が残らなくなります（[画面の追加](#画面の追加)を参照）。あわせて CrossDesk 1.7.8 に対応し、接続していない間に作成した画面は CrossDesk を再起動せずに自動で登録され、Android でもネイティブジェスチャーが使えます。CrossDesk は 1.7.8 以降が必要です。 |
| **2026‑12‑03** | 🆕 **RustDesk に対応**：要望の多かったオープンソースのリモートデスクトップアプリ [RustDesk](https://github.com/rustdesk/rustdesk) に対応しました。**セルフホストの ID / リレーサーバーが必要です**。公式の公開サーバーは海外にあり、中国本土からは接続しにくく遅延も大きいため、これまで対応を予定していませんでした。今回コミュニティから対応 PR が寄せられ、私たちもサーバーを自前で構築し、直接接続・リレー・4G の実機まで全工程を実測して快適に使えることを確認したため、正式に対応しました。画面と App ライブラリは UU远程 と同じです。スマートフォン側はタッチモードを選択してください。ドラッグによるテキスト選択は使用できません（[ネイティブなジェスチャー](#ネイティブなジェスチャー)を参照）。サーバーの構築と実測結果は[セルフホストサーバー](docs/remotes/rustdesk/self-hosted.md)（中国語）、初回の設定は[クイックスタート](#quick-start)を参照してください。初期アダプターを提供してくれた wenghaoping に感謝します（#80）。 |
| **2026‑12‑02** | ✨ **タッチ・デスクトップの 2 つのモード**：画面ごとにタッチモードまたはデスクトップモードを選べるようになりました。デバイスには依存しません。Magic Keyboard を接続した iPad や、キーボード・マウスを接続したスマートフォンではデスクトップモードを選ぶと、黒帯なしで画面いっぱいに表示し、複数のウィンドウを自由に配置できます。[2 つのモード](#modes)を参照してください。 |
| **2026‑11‑30** | 🆕 **AskLink に対応**：[AskLink](https://www.asklink.com)（连连控）に対応しました。画面と App ライブラリは UU远程 と同じです。AskLink は 1 本指のスワイプを表示の移動に使うため、スクロールは長押ししてからドラッグに変わります。[ネイティブなジェスチャー](#ネイティブなジェスチャー)を参照してください。初回の設定は[クイックスタート](#quick-start)を参照してください。 |
| **2026‑11‑26** | 🆕 **向日葵に対応**：向日葵公式による対応版 [Snug for Sunlogin](https://github.com/skyvense/snug-sunlogin) が公開されました。macOS と Windows のホストに対応し、向日葵公式が独立して開発・メンテナンスしています。ダウンロードと問題の報告は同リポジトリへお願いします（[コミュニティ移植版](#ports)を参照）。向日葵公式の対応に心より感謝します。 |
| **2026‑11‑23** | 🆕 **CrossDesk に対応**：無料・オープンソースのリモートデスクトップアプリ [CrossDesk](https://github.com/kunkundi/crossdesk) に対応しました。画面、ネイティブなジェスチャー、App ライブラリは UU远程 と同じです。初回の設定は[クイックスタート](#quick-start)を参照してください。 |
| **2026‑11‑18** | 💎 **UU远程 の VIP 会員の方へ**：2026 年 12 月 1 日より、UU远程 はマルチディスプレイおよび仮想ディスプレイ機能を VIP に移行します。Snug は仮想ディスプレイ上に構築されています。もし UU远程 の VIP 会員であれば、ぜひお試しください。 |
| **2026‑11‑18** | 🤝 **私たちの立場**：Snug は独立したコミュニティプロジェクトであり、UU远程 とは商業的なつながりはありません。購読するかどうかは UU远程 そのものについての判断であり、Snug のためだけに購読する必要はありません。連携部分は差し替え可能なアダプター層に切り出してあるため、他のアプリへの対応を追加する PR やフォークでの独自対応を歓迎します（[開発](#development)を参照）。 |

> [aoyamashou/UUyc-companion](https://github.com/aoyamashou/UUyc-companion)（AoyamaShou 作の UU Remote Companion、MIT ライセンス）を引き継いだもので、元の著作権表示とコミット履歴を完全に保持しています。2.0 でスマートフォン画面を中心に再設計し、2.6 でタブレットとコンピュータに拡張し、2.12 から画面ごとにタッチモードとデスクトップモードを選べるようになりました。

<h1 id="download">📥 ダウンロード</h1>

<img src="Assets/AppIcon/AppIcon-1024.png" width="88" align="left" alt="Snug アイコン">

**Snug for macOS** [![Latest release](https://img.shields.io/github/v/release/zephyr4123/snug?label=release&color=blue)](https://github.com/zephyr4123/snug/releases/latest)<br>Apple シリコンと Intel に対応したユニバーサルパッケージ、macOS 14 以降<br>Apple による署名と公証済み。Applications にドラッグしてインストールします

<br clear="left">

| 入手先 | 備考 | ダウンロード |
| :--- | :--- | :--- |
| **中国ミラー** | Tencent Cloud CDN。中国本土では推奨 | [Snug.dmg](https://dl.zephyrxiang.com/snug/latest/Snug.dmg) |
| **GitHub Releases** | リリースノート、チェックサム、過去のバージョン | [Releases へ](https://github.com/zephyr4123/snug/releases/latest) |

どちらの入手先も同一のパッケージです。Snug は操作対象の Mac にのみインストールします。操作側では UU远程、CrossDesk、AskLink、RustDesk（セルフホストサーバー）、ToDesk のいずれかを使用します。

- **アップデート**：起動時に確認し、ワンクリックで更新。設定と権限は保持されます。手動での確認とアップデート元の切り替えは設定の「通用」（一般）ページ。2.1.0 より前のバージョンは手動での置き換えが必要です
- **向日葵**：公式対応版 [Snug for Sunlogin](https://github.com/skyvense/snug-sunlogin) を参照。macOS と Windows に対応
- **Windows ホスト**：[コミュニティ移植版](#ports)を参照

<details>
<summary>UU Remote Companion からの移行</summary>

2 つのアプリは同時に実行すると競合し、Snug は起動時に古いアプリの終了を促します。その watchdog ヘルパーが有効になっていた場合は、次のコマンドも実行してください：

```bash
launchctl bootout gui/$(id -u)/com.corndog.uudisplay.watchdog-agent
rm ~/Library/LaunchAgents/com.corndog.uudisplay.watchdog-agent.plist
```

</details>

<br>

<h1 id="quick-start">🚀 クイックスタート</h1>

お使いのリモートアプリの列に沿って設定します。初回の設定後は、普段どおり接続するだけです。

| 手順 | <img src="https://dl.zephyrxiang.com/snug/media/remote-uu.7b92201d.png" width="20" align="absmiddle" alt=""> UU远程 | <img src="https://dl.zephyrxiang.com/snug/media/remote-crossdesk.0ffdb226.png" width="20" align="absmiddle" alt=""> CrossDesk | <img src="https://dl.zephyrxiang.com/snug/media/remote-asklink.3cf3e6ce.png" width="20" align="absmiddle" alt=""> AskLink | <img src="https://dl.zephyrxiang.com/snug/media/remote-rustdesk.a7c33629.png" width="20" align="absmiddle" alt=""> RustDesk | <img src="https://dl.zephyrxiang.com/snug/media/remote-todesk.266ebfad.png" width="20" align="absmiddle" alt=""> ToDesk |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1. アプリ | Mac とスマートフォンに [UU远程](https://uuyc.163.com/) をインストール | Mac とスマートフォンに [CrossDesk](https://github.com/kunkundi/crossdesk) をインストール（Mac 側は 1.7.8 以降） | Mac とスマートフォンに [AskLink](https://www.asklink.com) をインストール | Mac とスマートフォンに [RustDesk](https://github.com/rustdesk/rustdesk) をインストールし、セルフホストの ID サーバーと Key を入力（[セルフホストサーバー](docs/remotes/rustdesk/self-hosted.md)（中国語）を参照） | Mac とスマートフォンに [ToDesk](https://www.todesk.com) をインストール |
| 2. Snug | Mac に Snug をインストールして開き、ウェルカム画面の案内に従ってアクセシビリティ権限を許可（macOS 27 で名称変更） | 同左 | 同左 | 同左 | 同左 |
| 3. 画面 | 操作不要。接続時に自動で作成 | 設定の「画面」ページで「提前准备虚拟屏」（仮想画面を事前に準備）をオンにすると画面がオンラインになります。画面の詳細で「适配远控」（合わせるリモート）を CrossDesk に設定 | 「提前准备虚拟屏」をオン。「适配远控」を 连连控（AskLink）に設定 | 接続時に自動で作成。画面の詳細で「适配远控」を RustDesk に設定 | 接続時に自動で作成。画面の詳細で「适配远控」を ToDesk に設定 |
| 4. スマートフォン | 操作不要 | フローティングメニューで「相対マウス」をタップして「アブソリュートマウス」に切り替え（ボタンは現在のモードを表示、選択は保持）。接続のたびに「マウスを隠す」をタップ | 接続のたびに入力モードをタッチに設定（既定はカーソル） | リモート画面のツールバーにある手のアイコンで「タッチモード」を選択（既定は「マウスモード」）。選択は保持されます | 操作不要。既定の「タッチ」モードのまま |
| 5. 接続 | Mac に接続し、画面リストで「Snug 手机屏」を選択 | Mac に接続し、フローティングメニューのディスプレイ一覧で「Snug 手机屏」を選択 | Mac に接続し、コントロールパネルでディスプレイを切り替えて最後の項目を選択（一覧に画面名は表示されません） | Mac に接続し、ディスプレイメニューで最後の項目に切り替え（メニューには番号のみ表示されます） | Mac に接続し（「进入桌面」）、ツールバーの「屏幕」（画面）で最後の項目に切り替え（メニューには番号のみ表示されます） |
| 6. 使用 | スマートフォン画面に App ライブラリが表示され、アプリやウィンドウをタップすると画面いっぱいに表示 | 同左。Android ではドラッグによるテキスト選択は使用できません（[ネイティブなジェスチャー](#ネイティブなジェスチャー)を参照） | 同左。スクロールは約 0.5 秒長押ししてからドラッグ（[ネイティブなジェスチャー](#ネイティブなジェスチャー)を参照） | 同左。ドラッグによるテキスト選択は使用できません（[ネイティブなジェスチャー](#ネイティブなジェスチャー)を参照） | 同左。スクロールは約 0.5 秒長押ししてからドラッグ（[ネイティブなジェスチャー](#ネイティブなジェスチャー)を参照） |

- **タブレット、コンピュータ、横向きのスマートフォン**：先に設定の「画面」ページで画面を追加し、接続後にその画面を選択。CrossDesk、AskLink、RustDesk、ToDesk では、画面の詳細で「适配远控」（合わせるリモート）を使うアプリに変更
- **キーボード・マウスで操作**：その画面をデスクトップモードに切り替え。[2 つのモード](#modes)を参照
- **画質**：リモートアプリの画質を最高に設定。それでもタブレットで柔らかく見える場合は、解像度を「最清晰」（最も鮮明）に合わせます。[解像度](#解像度)を参照
- **CrossDesk・AskLink**：再接続のタイミングは[既知の制限](docs/guide/limitations.ja.md)を参照
- **RustDesk**：セルフホストのサーバーのみ対応。公式の公開サーバーは海外にあり、中国本土からは接続しにくいため。構築と実測は[セルフホストサーバー](docs/remotes/rustdesk/self-hosted.md)（中国語）を参照

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/welcome.17a77714.png" width="30%" alt="ウェルカムウィンドウ：仕組みとアクセシビリティ権限"> <img src="https://dl.zephyrxiang.com/snug/media/settings-general.c04ca618.png" width="30%" alt="設定の「一般」ページ：ログイン時に起動、権限、ソフトウェアアップデート"><br><sub>ウェルカムウィンドウ · 設定：一般</sub></p>

<br>

<h1 id="screens">📐 デバイスごとに専用の画面</h1>

リモートデスクトップアプリはデスクトップ全体を操作側デバイスに合わせて縮小します。縦横比が合わないと黒帯が残り、文字やコントロールも小さくなります。Snug は操作側デバイスごとに縦横比の合った画面を追加し、機種に応じて比率とサイズを決めます。画面上の操作方法は[モード](#modes)で決まり、デバイスには依存しません。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/compare-uu-original.cf4158d1.png" width="36%" alt="UU远程 単体：デスクトップ全体がスマートフォンに縮小されている"> <img src="https://dl.zephyrxiang.com/snug/media/phone-claude-code.93e21d9d.png" width="36%" alt="Snug：ウィンドウが画面いっぱいに表示され、文字が大きい"><br><sub>同じ内容 · 左：UU远程 単体 · 右：Snug</sub></p>

| 画面 | 比率とサイズ | 既定のモード |
| :--- | :--- | :--- |
| スマートフォン · 縦向き / 横向き | 機種と合わせるリモートの表示領域から計算、2x HiDPI | タッチ |
| タブレット · 横向き / 縦向き | 機種と合わせるリモートの表示領域から計算、文字はネイティブよりやや大きい | タッチ |
| コンピュータ · 横向き | 操作側コンピュータの解像度。MacBook のノッチ領域は空けたまま、ピクセル等倍 | デスクトップ |

### 画面の追加

最大 4 画面まで、それぞれ個別にオン・オフ可能。オフにした画面はセッション中に作成されません。接続後、リモートアプリの画面リストで使用する画面を選択します。

| 設定 | 詳細 |
| :--- | :--- |
| デバイス | スマートフォン、タブレット、コンピュータ。比率と既定のモードを決定 |
| 機種 | 19 ブランドのスマートフォン 785 機種とタブレット 46 機種、さらに Mac 13 機種と一般的なコンピュータ解像度 9 種を内蔵。縦横比（例：9×20）や解像度（例：1920×1080）のカスタム指定も可能。変更は即座に反映され、再接続は不要 |
| 合わせるリモート | スマートフォン・タブレット画面の縦横比を、選んだリモートアプリの表示領域（ツールバーやセーフエリアはアプリごとに異なる）に合わせ、そのアプリで接続したときの黒帯を最小限に。既定は UU远程、追加後に画面の詳細または画面上の画面設定で変更でき、即座に反映 |
| 向き | 縦向きまたは横向き。画面の追加時に選択。縦横両方で使う場合は 1 画面ずつ用意し、画面の詳細からもう一方の向きをワンクリックで追加 |
| 名前 | リモートアプリの画面リストに表示され、識別しやすくなります |
| モード | タッチまたはデスクトップ。いつでも切り替え可能。[2 つのモード](#modes)を参照 |

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/settings-add-screen.f8d1c63d.png" width="46%" alt="画面を追加：デバイス、向き、機種、名前"> <img src="https://dl.zephyrxiang.com/snug/media/phone-models.5507b361.png" width="30%" alt="機種ページ：現在の機種、カスタム縦横比、ブランド別の機種"><br><sub>左：画面を追加 · 右：機種はブランド別、カスタム縦横比にも対応</sub></p>

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/settings-screens-remote.2478d370.png" width="43%" alt="セッション中の Snug 設定の「画面」ページ：画面リストとメインディスプレイに設定"> <img src="https://dl.zephyrxiang.com/snug/media/uu-screen-list.a161e201.png" width="46%" alt="4 つの Snug 画面を表示する UU远程 の画面メニュー"><br><sub>左：Snug 設定の画面リスト · 右：セッション中の UU远程 の画面リスト</sub></p>

> ディスプレイのない Mac mini・Mac Studio：Snug の画面がシステムの既定画面を置き換え、操作側デバイスの解像度で完全なデスクトップを提供します。

### 解像度

スマートフォン・タブレット画面の既定の幅は、モバイル向けの文字サイズに合わせています。1 画面により多くの内容を表示したいときは、縦横比を保ったまま解像度を上げられます。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/settings-resolution.7d1a561b.png" width="56%" alt="解像度の調整ウィンドウ：画面全体のプレビュー、ポイント数と鮮明さ、スライダー"> <img src="https://dl.zephyrxiang.com/snug/media/phone-resolution.f16f53e9.png" width="25%" alt="スマートフォン画面の解像度ページ：プレビュー、ポイント数と鮮明さ、スライダー"><br><sub>左：設定の調整ウィンドウ（iPad 横向き）· 右：スマートフォン画面の解像度ページ</sub></p>

- **プレビューしてから適用**：スライダーのドラッグで変わるのはプレビューのみ。「应用」（適用）で約 0.5 秒後に反映され、画面は切断されません
- **最も鮮明**：配信ピクセルが操作側デバイスの画面と一致する段階をスライダー上に表示。これより下ではやや柔らかく、上では表示内容が増えるのみ
- **入口**：設定の画面詳細にある「分辨率 · 调整…」（解像度 · 調整…）、またはタッチモードの画面の「屏幕设置」（画面設定）。画面ごと、縦横ごとに個別に保存され、機種を変更すると既定に戻ります

### メインディスプレイに設定

任意、既定ではオフ。設定の「画面」ページの下部にあります。選択した画面は Mac のメインディスプレイとしてその場に留まり、UU远程、AskLink、RustDesk、ToDesk は接続のたびにその画面に到達し、メニューバー、Dock、元のメインディスプレイにあったウィンドウも一緒に表示されます。

- **トレードオフ**：Dock、新しいウィンドウ、システム警告、ロック画面のログインプロンプトはすべてこの画面に表示され、Mac 本体では見えません。セッション中に Mac がロックされた場合は、操作側デバイスから解除できます。ディスプレイのない Mac や主にリモートで使う Mac 向け
- **オフにする方法**：設定で「不改」（変更しない）に戻す、メニューバーの「取消设为主屏」（メインディスプレイ設定を取消）、またはこの画面の画面設定にある「取消主屏」（メインを取消）。Mac で再び作業する前にオフにしてください
- **セッション終了時**：画面とその上のウィンドウはそのまま残り、次の接続に備えます。設定をオフにするか Snug を終了すると、ウィンドウが戻り、メインディスプレイと配置が復元されます

常駐する理由：[仕組み](docs/architecture/how-it-works.md#设为主屏)（中国語）

### Dock を本体に残す

任意、既定ではオフ。設定の「画面」ページの下部にあります。macOS ではポインタが画面の下端に留まると、Dock がその画面へ移動します。「程序坞不移入 Snug 屏幕」（Dock を Snug 画面に移動させない）をオンにすると、セッション中にポインタが Snug 画面の下端に触れても、Dock は Mac 本体の画面に残ります。Dock が左側または右側にある場合、メインディスプレイのその側にある画面へ Dock が移るため、Snug 画面は反対側へ移動します。メインディスプレイに設定した画面は例外で、Dock は通常どおりそこに表示されます。

<br>

<h1 id="modes">🔀 2 つのモード</h1>

各画面で「触摸」（タッチ）または「桌面」（デスクトップ）モードを選べます。デバイスには依存しません。タッチモードは指での操作向け、デスクトップモードはキーボード、マウス、トラックパッド向けです。

| | ✋ タッチ | 🖥 デスクトップ |
| :--- | :--- | :--- |
| 利用シーン | スマートフォンの縦持ち・横持ち、タブレットを指やスタイラスで操作 | コンピュータからのリモート操作、Magic Keyboard を接続した iPad、キーボード・マウスを接続したスマートフォンやタブレット |
| ウィンドウ | 1 つのウィンドウが画面全体を占有 | 黒帯なしで画面いっぱいに表示。複数のウィンドウを元のサイズのまま自由に配置 |
| 操作 | 1 本指のスワイプでスクロール · 長押しで選択 · 長押しして離すと右クリック | タップとドラッグはマウスとして処理し、ジェスチャーは変換しない |
| 文字サイズ | ターミナルとコードエディタで個別に調整可能。スマートフォンでは既定で拡大 | 変更しない。アプリ内で ⌘+ / ⌘− で拡大縮小 |
| App ライブラリ | 画面のホームページ | 左端の細いタブから開く |
| スクリーンショット | 対応 | 非対応 |
| 既定の対象 | スマートフォン、タブレット | コンピュータ |

- **使い方に応じて切り替え**：未選択の場合はデバイスの種類に従います。同じ iPad でも、指で操作するときはタッチ、Magic Keyboard を接続したらデスクトップに
- **3 か所で切り替え、即時反映**：設定の画面詳細、タッチモードの画面の画面設定、デスクトップモードの App ライブラリ上部。再接続は不要で、切り替え前に画面上のウィンドウが元に戻ります

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-screen-settings.9617ffca.png" width="30%" alt="画面設定：モード、機種、解像度、この画面を抜ける"> <img src="https://dl.zephyrxiang.com/snug/media/settings-screen-detail.00631a7c.png" width="46%" alt="設定の画面詳細：機種、向き、解像度、モード"><br><sub>左：タッチモードの画面の画面設定 · 右：設定の画面詳細</sub></p>

<br>

<h1 id="touch">✋ タッチモード</h1>

1 つのウィンドウが画面いっぱいに表示され、タッチ操作は iPhone のジェスチャーに変換されます。App ライブラリが画面のホームページです。

**利用シーン**：スマートフォンの縦持ち・横持ち、タブレットを指やスタイラスで操作、外出先などキーボードとマウスを持ち歩けない場面。

### App ライブラリ

モバイルデバイスから Mac のアプリを管理：検索、起動、切り替え、新規作成、閉じる、終了まで、デスクに戻ることなく行えます。

- **実行中**（「运行中」）：実行中のアプリごとに 1 枚のカードを表示し、その下にウィンドウを一覧表示。最近使ったアプリほど上に表示（⌘Tab と同じ順序）。どのディスプレイや Space にあっても、全画面でも最小化されていても、ここで見つかります
- **ピン留め**（「置顶」）：アプリのカードの「置顶」をタップすると最上部に固定され、ピン留めした順に並びます。「すべて」でも最上部に表示
- **すべて**（「全部」）：Mac 上のすべてのアプリのグリッド。実行中でないアプリをタップすると起動します
- **検索**：アプリ名とウィンドウタイトルを、中国語、英語、フルピンイン、ピンイン頭文字で検索。「bwl」でメモ（「备忘录」）が見つかります
- **2 カラム**：横向きのスマートフォンとタブレットでは、左にアプリ、右に選択したアプリのウィンドウ

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-library-running.3cdfa52e.png" width="30%" alt="実行中：ピン留めしたアプリが最上部、アプリごとに 1 枚のカード、その下にウィンドウ"> <img src="https://dl.zephyrxiang.com/snug/media/phone-library-all.97e5e2a0.png" width="30%" alt="すべて：Mac 上のすべてのアプリのグリッド"> <img src="https://dl.zephyrxiang.com/snug/media/phone-library-search.379c0db4.png" width="30%" alt="検索：bwl でメモが見つかる"><br><sub>実行中 · すべて · ピンイン頭文字検索</sub></p>

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-landscape-library.37e8547a.png" width="52%" alt="横向きのスマートフォン：左にアプリ、右に選択したアプリのウィンドウ"> <img src="https://dl.zephyrxiang.com/snug/media/tablet-landscape-library.dd7bfb95.png" width="41%" alt="横向きのタブレット：左にアプリ、右に選択したアプリのウィンドウ"><br><sub>2 カラム · 横向きのスマートフォン · タブレット</sub></p>

| 操作 | 方法 |
| :--- | :--- |
| 開く | ウィンドウをタップすると画面いっぱいに表示。アプリをタップすると最近使ったウィンドウを開く |
| 新規作成 | アプリのカードの「新窗口」（新しいウィンドウ）をタップ。画面の幅で開きます |
| 閉じる・終了 | ウィンドウの隣の閉じるボタン、またはアプリのカードの「退出」（終了）をタップし、もう一度タップして確定。10 秒後に強制終了が可能。保存の確認は現在の画面に表示されます |
| 戻る | 下部のインジケータバーで App ライブラリに戻る。左上の「‹ アプリ名」で現在のウィンドウに戻る |
| 画面設定 | 右上の画面設定：モード、機種、合わせるリモート、解像度。下部の「退出此屏幕」（この画面を抜ける）でウィンドウが戻り、画面が削除され、次のセッションで復元 |

### 全画面ウィンドウ

選択したウィンドウが画面全体に表示され、別のウィンドウを選ぶと元のウィンドウは自動的に元の場所に戻ります。どんなアプリでも動作し、特定の AI に縛られません。ターミナルの Claude Code や ChatGPT デスクトップアプリの Codex も、デスクにいるときと同じように使えます。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/ipad-landscape-vscode.7524622f.png" width="56%" alt="横向きの iPad：VS Code が大きな文字で画面いっぱいに表示されている"> <img src="https://dl.zephyrxiang.com/snug/media/ipad-portrait-safari.22fa3ccc.png" width="27%" alt="縦向きの iPad：Safari が画面いっぱいに表示されている"><br><sub>iPad · 横向き · 縦向き</sub></p>

**最小幅のあるアプリ**：まず画面の幅に合わせて広げ、それ以上縮められない場合は、ちょうど収まる解像度に画面を切り替えます。比例スケーリングで全体を表示し、タップ位置も正確です。こうしたウィンドウでは文字がやや小さくなるため、ピンチで拡大できます。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-chatgpt.a28ef053.png" width="36%" alt="ChatGPT デスクトップアプリの Codex が Snug のスマートフォン画面いっぱいに表示されている"> <img src="https://dl.zephyrxiang.com/snug/media/phone-fit-settings.4e526ad6.png" width="36%" alt="最小幅を強制するシステム設定が、スマートフォン画面いっぱいに表示されている"><br><sub>左：ChatGPT デスクトップアプリの Codex（ファイルリンクは伏せています） · 右：最小幅があるにもかかわらず画面いっぱいに表示されるシステム設定</sub></p>

### ネイティブなジェスチャー

リモートデスクトップのモバイルクライアントの多くはトラックパッドのジェスチャー規則に従います。タッチモードの画面では、Snug がそれらをタッチスクリーンの規則に再マッピングします。Mac 本体のトラックパッドとマウスには影響しません。

| タッチ | UU远程 単体 | Snug · UU远程、CrossDesk | Snug · AskLink | Snug · RustDesk | Snug · ToDesk |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 本指のスワイプ | マウスドラッグ。誤ってテキストが選択されやすい | 慣性付きのスクロール | 使用不可：AskLink が表示の移動に使用 | 慣性付きのスクロール | 使用不可：ToDesk が表示の移動に使用 |
| 長押ししてからドラッグ | マウスドラッグ | テキスト選択（Android の CrossDesk では使用不可） | 慣性付きのスクロール | 使用不可：RustDesk は長押しで右クリックを送り、その後のドラッグは送信しない | 慣性付きのスクロール |
| 長押ししてから離す | 通常のクリック | コンテキストメニュー（Android の CrossDesk では約 0.4 秒長押しで表示） | コンテキストメニュー（約 1 秒長押し） | コンテキストメニュー（約 0.5 秒長押しで表示） | 使用不可：iPhone では何も送られず、Android ではクリック。右クリックは 2 本指でタップ |

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-demo.2cee4e81.webp" width="30%" alt="ライブデモ：ウィンドウを開き、ポップアップキーボードでコマンドを入力し、セッションを再開し、1 本指でスクロールし、一覧に戻る"> <img src="https://dl.zephyrxiang.com/snug/media/phone-context-menu.997dd70f.png" width="30%" alt="長押しのコンテキストメニュー"><br><sub>1 本指スクロール · 長押しのコンテキストメニュー</sub></p>

スマートフォン側の設定：CrossDesk はアブソリュートマウスにして仮想マウスを隠す、AskLink はタッチ、RustDesk はタッチモード、ToDesk はタッチ（既定）。[クイックスタート](#quick-start)を参照。Android の CrossDesk は長押し（約 0.4 秒、システムの長押し時間に従う）で右クリックを送り、その後のドラッグは送信しません。

### 文字の拡大

- **自動拡大**：Ghostty、Terminal、iTerm2、VS Code、Cursor、Zed は画面いっぱいに表示すると自動的に拡大し、アプリごとに記憶。ウィンドウカードの A− / A+ でいつでも調整
- **スマートフォンとタブレットの 2 段階**：スマートフォンは既定で 2 段階拡大、タブレットは既定で拡大なし。タッチモードのコンピュータ画面はタブレット扱い。既定の段階は設定の「触控」（タッチ）ページで調整
- **その他のアプリ**：Snug は調整しません。その場に理由と手動で拡大縮小する方法を表示

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-zoom-note.8d995171.png" width="30%" alt="文字サイズを調整できないアプリ：その場に理由と手動での拡大縮小方法を表示"> <img src="https://dl.zephyrxiang.com/snug/media/phone-zoom-why.c583b276.png" width="30%" alt="文字サイズ：アプリの種類ごとに調整する・しない理由"><br><sub>左：調整できない場合は理由と方法を表示 · 右：「为什么？」（なぜ？）で種類ごとに説明</sub></p>

### スクリーンショット

設定の「触控」（タッチ）ページでオンにすると、下部のインジケータバーの左にカメラボタンが表示されます。1 タップで全画面ウィンドウをネイティブピクセルのまま Mac のクリップボードにキャプチャし、リモート圧縮の影響を受けません。左下のサムネイルをタップするとトリミングできます。既定ではオフ。オンにするには別途「画面とシステムオーディオの収録」権限（macOS 14 では画面収録）が必要です。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/phone-screenshot-thumbnail.3dfb4e94.png" width="30%" alt="キャプチャ後に左下に表示されるサムネイル"> <img src="https://dl.zephyrxiang.com/snug/media/phone-screenshot-crop.0bd33902.png" width="30%" alt="トリミング：角や辺をドラッグして範囲を狭める"><br><sub>左：キャプチャ後のサムネイル · 右：タップしてトリミング</sub></p>

<br>

<h1 id="desktop">🖥 デスクトップモード</h1>

操作側デバイスの画面いっぱいに表示してリモート映像の上下・左右の黒帯をなくし、文字もより大きく鮮明に表示します。複数のウィンドウを自由に配置でき、キーボード、マウス、トラックパッドはそのまま使えます。

**利用シーン**：コンピュータからのリモート操作、Magic Keyboard を接続した iPad、Bluetooth キーボード・マウスを接続したスマートフォンやタブレット。

### 黒帯なし・大きな文字

リモートデスクトップアプリはデスクトップ全体を操作側デバイスに縮小して表示するため、黒帯が残り、文字も小さくなります。Snug は操作側デバイスに合わせて画面の比率とサイズを決め、2x HiDPI で描画します。黒帯なしで画面いっぱいに表示し、文字は鮮明さを保ったまま大きくなります。コンピュータでは操作側デバイスの解像度と同じで、MacBook のノッチ領域は空けたまま、ピクセル等倍で、文字は本体と同じサイズです。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/macbook-uu-original.4c593493.png" width="46%" alt="MacBook Air 上の UU远程 単体：4K ディスプレイの上下に黒帯があり、文字が小さい"> <img src="https://dl.zephyrxiang.com/snug/media/macbook-snug.32bf15ab.png" width="46%" alt="MacBook Air 上の Snug デスクトップモード：同じウィンドウが画面いっぱいに表示され、文字がネイティブサイズ"><br><sub>同じウィンドウ · 左：UU远程 単体 · 右：Snug デスクトップモード</sub></p>

> コンピュータの黒帯除去は、Snug の前身である [UUyc-companion](https://github.com/aoyamashou/UUyc-companion)（AoyamaShou 作の UU Remote Companion）に由来します。Snug はこれを追加の画面として引き継いでいます。既存のディスプレイはそのまま残り、メインディスプレイは既定では変更されません。

### App ライブラリ

画面左端の細いタブをタップして開きます。リモート側が他の画面を見られない、またはウィンドウをドラッグできない場合に、ウィンドウの切り替えと移動に使います。

- **場所ごとにグループ化**：実行中のウィンドウを「此屏幕」（この画面）「其他位置」（他の場所）「无窗口」（ウィンドウなし）の 3 グループに分け、グループ名がそのまま操作を示します：切り替え、この画面へ移動、起動。他の場所にあるウィンドウには所在の画面を表示
- **ワンクリックで復元**：移動したウィンドウは「この画面」グループから元の場所に戻せます
- **ピン留め**：行やアイコンを右クリックしてピン留め。タッチモードと共通で、ピン留めしたアプリには「已置顶」（ピン留め済み）と表示
- **上部**：画面名とモードを表示し、ワンクリックでタッチモードに切り替え。すべて・検索はタッチモードと同じ

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/desktop-library-panel.a0a583c4.png" width="38%" alt="デスクトップモードの App ライブラリ：左端のタブから開き、ウィンドウを場所ごとにグループ化、ワンクリックで切り替え・移動・復元"><br><sub>デスクトップモード：左端のタブから開く App ライブラリ</sub></p>

<br>

<h1 id="compare">🆚 他の方法との比較</h1>

| 方法 | 制限 | Snug |
| :--- | :--- | :--- |
| **AI アシスタント内のリモート操作** | 例：Claude Remote Control や ChatGPT の Codex。ベンダー自身の AI セッションに限定 | 任意のターミナルやアプリ。[全画面ウィンドウ](#全画面ウィンドウ)を参照 |
| **UU远程 の組み込みターミナル** | UU远程 独自の tmux で動作し、ローカルのターミナルとは別物。Mac 上で進行中の作業を再開できない | Mac の既存のターミナルウィンドウ |
| **ディスプレイエミュレータや仮想ディスプレイツール** | 比率が 1 種類のみで、デバイスを切り替えるたびに黒帯が戻る。タッチジェスチャーもウィンドウ管理もない | デバイスごとに専用の画面。タッチモードではネイティブなジェスチャー、両モードで App ライブラリ |

<br>

<h1 id="isolation">🔒 分離と復元</h1>

- **セッション終了時に復元**：ウィンドウが戻り、文字サイズが復元され、Snug の画面が削除されます。メインディスプレイに設定した画面と事前に準備した画面は残ります
- **影響は Snug の画面のみ**：ディスプレイをオフにすることも、他のウィンドウに触れることもありません。Snug の画面に切り替えていなければ、リモートアプリは従来どおりに動作します。メインディスプレイは既定では変更されません
- **まず記録、それから変更**：元のウィンドウ位置と文字サイズを事前に記録し、Snug が予期せず終了しても復元できます。モバイルデバイス上で直接閉じたウィンドウも、次にそのアプリが Snug 画面のサイズで開くときに元の場所に戻り、文字サイズも復元されます
- **削除前にクリア**：Snug 画面上で直接開いたウィンドウは、画面の削除前にメインディスプレイへ移動されます
- **応答のないアプリはそのまま**：アプリが応答していない間はウィンドウを強制的に移動せず、その理由を画面に表示します
- **データ収集なし**：アップデート確認以外のサーバー接続はありません。スクリーンショットは Mac のクリップボードにのみ送られ、保存されません

<br>

<h1 id="limits">🚧 既知の制限</h1>

文書化されていない macOS API に依存しており、macOS のメジャーアップデート後に動作しなくなる可能性があります。Snug は公式製品ではなく、UU远程、CrossDesk、AskLink、RustDesk、ToDesk およびその開発元とは無関係です。これらのアップデートが一部の機能に影響する場合があります。各リモートアプリの画面認識やジェスチャーの違いなど、その他の制限と対処法は[既知の制限](docs/guide/limitations.ja.md)を参照してください。

<br>

<h1 id="development">🔧 開発</h1>

**ソースからビルド**（Xcode 26 以降が必要、開発者アカウントは不要）

```bash
git clone https://github.com/zephyr4123/snug.git
cd snug && ./snug dev install
```

開発、リリース、運用はコマンドラインツール `snug` ひとつで行います。コマンドはグループ別に整理され、各グループにヘルプがあります。生成されるファイルはすべて `.snug/` にまとめ、バージョン管理には含めません。

```
snug
├── dev       ゲート、テスト版、インストール、リモートアプリ互換チェック、実験台
├── release   パッケージ作成、公証、GitHub と中国ミラーへの公開
├── ops       README の画像と動画、ダウンロード数
└── self      snug コマンドの追加と削除
```

```bash
./snug self link           # snug コマンドを追加。以後どのディレクトリでも使用可（依存のインストールなし、シェル設定は変更しない）
snug dev check             # ゲート：レッドライン、コミット、ドキュメント、アダプター境界と CLI 自己チェックの後、ビルドして全テストを実行（CI も同じ）
snug dev install           # ビルド、インストールして起動
snug dev remote-check uu   # リモートアプリ更新後の互換チェック
snug release ship          # リリース：ゲート → 公証 → GitHub Release と中国ミラー → 両方を照合
```

- 3 層構造：`SnugCore`（純粋なロジック）→ `SnugSystem`（システムインターフェース）→ `Snug`（UI）。UU远程、CrossDesk、AskLink、RustDesk、ToDesk のアダプターは `Sources/Remotes` にあります
- 全コマンド、リリース手順、起動引数、データの場所：[開発ガイド](docs/development/README.md)（中国語）
- 接続検知、ウィンドウ配置、ジェスチャー変換：[仕組み](docs/architecture/how-it-works.md)（中国語）

**他のリモートアプリへの対応**：アーキテクチャは整備済みです。コアは特定のリモートアプリに依存せず、新たに対応するにはそのアプリ用のアダプターを追加するだけです。対応を追加する PR を歓迎します。フォークして独自に対応することもできます：[リモートアプリの追加](docs/remotes/README.md)

<br>

<h1 id="uninstall">🧹 アンインストール</h1>

1. メニューバーから Snug を終了します（先にウィンドウが復元されます）
2. Snug を Applications からゴミ箱に移動します
3. 任意：`rm -rf ~/Library/Application\ Support/Snug ~/Library/Logs/Snug.log*` で設定とログを削除します
4. 任意：システム設定のアクセシビリティから Snug を削除し、スクリーンショットを使った場合は「画面とシステムオーディオの収録」からも削除します

<br>

<h1 id="ports">🌐 コミュニティ移植版</h1>

移植版は開発元によって 2 種類に分かれます：

- **公式対応版**：リモートデスクトップアプリの開発元が公式に開発し、自社アプリに Snug を対応させたもの
- **個人移植版**：コミュニティの開発者が個人で開発し、Snug を他のプラットフォームへ移植したり、他のリモートアプリに対応させたりしたもの

**公式対応版**

| リモートアプリ | プロジェクト | 開発元 | プラットフォーム | 備考 |
| :--- | :--- | :--- | :--- | :--- |
| 向日葵 | [Snug for Sunlogin](https://github.com/skyvense/snug-sunlogin) | 向日葵公式 | macOS / Windows | Swift / Rust。Snug 2.5.0 がベース。Snug と同じ Mac に共存可能 |

**個人移植版**

| プラットフォーム | プロジェクト | メンテナー | 同期バージョン | 備考 |
| :--- | :--- | :--- | :--- | :--- |
| Windows 10 / 11 | [snug-win](https://github.com/nicocart/snug-win) | [nicocart](https://github.com/nicocart) | Snug 2.8.0 | C# / .NET 10 / WPF。UU远程 と CrossDesk に対応 |
| Windows x64 | [Snug for Windows](https://github.com/rizetngan/snug-for-windows) | [rizetngan](https://github.com/rizetngan) | Snug 2.5.0 | C# / .NET 10 / WPF。安定版リリースあり |
| Windows x64 | [snug-win-rust](https://github.com/mirakyux/snug-win-rust) | [mirakyux](https://github.com/mirakyux) | Snug 2.7.4 | Snug と snug-win をもとに書き直し。Rust / egui。ドライバー同梱の単一 EXE |
| macOS / Windows 11 | [rustdesk-snug](https://github.com/TangSY/rustdesk-snug) | [TangSY](https://github.com/TangSY) | Snug 2.12.0 | RustDesk に対応。Swift / Rust。Windows 版は開発版で、対応版 RustDesk と仮想ディスプレイドライバーが必要 |

各移植版は、それぞれの開発元が独立して開発・リリース・メンテナンスしています。このリポジトリは macOS 版のみを開発・テストしており、これらの移植版はテストしていません。問題は各リポジトリに報告してください。

<br>

<h1 id="sponsor">☕ スポンサー</h1>

Snug は無料のオープンソースです。お役に立てたなら、コーヒー一杯分のご支援をいただけると、今後の開発と保守の励みになります。

<p align="center"><img src="https://dl.zephyrxiang.com/snug/media/sponsor-wechat.e4a93cbc.jpg" width="30%" alt="WeChat Pay の QR コード"> <img src="https://dl.zephyrxiang.com/snug/media/sponsor-alipay.bd597066.jpg" width="27%" alt="Alipay の QR コード"><br><sub>WeChat Pay · Alipay</sub></p>

<br>

<h1 id="thanks">🙏 謝辞</h1>

まず何よりも、**[UU远程](https://uuyc.163.com/)** に心からの敬意を表します。

- **卓越した品質**：安定した接続、応答性の高い操作、自由に調整できる画質とフレームレート。リモート操作は、エンコード、転送、ネットワークをまたぐ接続性など、数多くのエンジニアリング上の課題にわたります。日々の仕事が頼りにできる水準に到達すること自体が、それだけで並外れた技術的成果です
- **3 年間無料**：これほど技術的ハードルの高い製品が、3 年間すべての人に無料で提供され続けたことは、リモートアクセスのエコシステム全体への真の贈り物でした。この開かれた姿勢こそが、コンパニオンアプリや 1 本指スクロールから仮想ディスプレイに至るまで、コミュニティが積み重ねを続けることを可能にしており、Snug もそこから生まれました
- **商業化を支持**：優れた製品は報われるべきです。私たちは UU远程 の有料サービスを全面的に支持しており、作者もすぐに VIP を購読しました

心からの感謝を込めて。

同様に、以下のプロジェクトと貢献者の方々にも感謝します：

- [UUyc-companion](https://github.com/aoyamashou/UUyc-companion)（MIT）：AoyamaShou 作、Snug の前身
- [Better Remote](https://github.com/pincc-debug/better-remote)（MIT）：pincc-debug 作、UU远程 での 1 本指スクロールの手法
- [PermissionFlow](https://github.com/jaywcjlove/PermissionFlow)（MIT）：jaywcjlove（小弟调调）作、権限オンボーディングとドラッグして許可するパネル
- [FreeDisplay](https://github.com/huberdf/FreeDisplay)（MIT）：huberdf 作、`CGVirtualDisplay` インターフェースの宣言
- [CrossDesk](https://github.com/kunkundi/crossdesk)（GPL-3.0）：kunkundi 作、無料・オープンソースのリモートデスクトップアプリ。Snug は公開されている挙動に基づいて連携しており、そのコードは含みません
- [RustDesk](https://github.com/rustdesk/rustdesk)（AGPL-3.0）：オープンソースのリモートデスクトップアプリ。Snug は公開されている挙動とローカルインターフェースに基づいて連携しており、そのコードは含みません
- [Snug for Sunlogin](https://github.com/skyvense/snug-sunlogin)（MIT）：向日葵公式作、Snug の向日葵対応版（macOS、Windows）
- コミュニティの PR 作者：bubble、gencheng liu、Rongzheng Liu（#10、全画面 Space での UU远程 ウィンドウの読み取り）；yupeng（#26、ディスプレイをまたぐウィンドウをメインディスプレイ経由でルーティング）；李小双（#30、#36、切断直後のセッション終了と、画面削除前および再接続待ち中のポインタの画面外への移動）；LI Long（#31、マルチディスプレイのウィンドウ復元とメニューバー配置の調査）；11ze（#39、バックグラウンドのスキャンとアクセシビリティ読み取りの負荷軽減）；eltociear（#40、日本語版 README）；Nexmoe（#58、CrossDesk の初期アダプター）；rangerTao（#57、UU远程 で画面を切り替えた際の誤った切断判定の特定と修正方針；#61、コンピュータ画面のサイド切り替えの発案と初版）；wenghaoping（#80、RustDesk の初期アダプター）
- 仮想ディスプレイの実装は [DeskPad](https://github.com/Stengo/DeskPad)、[Side Screen](https://github.com/tranvuongquocdat/SideScreen)、Chromium を参考にしています

<br>

<h1 id="stars">⭐ スター履歴</h1>

<p align="center"><a href="https://www.star-history.com/#zephyr4123/snug&Date"><picture><source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=zephyr4123/snug&type=Date&theme=dark"><source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=zephyr4123/snug&type=Date"><img src="https://api.star-history.com/svg?repos=zephyr4123/snug&type=Date" width="80%" alt="Snug の GitHub スターの推移"></picture></a></p>

<br>

<h1 id="license">📄 ライセンス</h1>

[MIT](LICENSE) © 2026 AoyamaShou, © 2026 zephyr4123
