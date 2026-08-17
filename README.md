# paters club RADIO 会員限定ページ

YouTube（限定公開）を埋め込んだページを **パスワード付き** で GitHub Pages に公開する。
ページ丸ごとAES暗号化（StatiCrypt）してるので、パスを知らない人はソースを見ても動画IDが分からない。

## フォルダ構成

```
radio-page/
├── src/index.html   ← 編集するのはココだけ（動画ID・タイトル・説明文）
├── build.sh         ← 暗号化してdocs/に出力
├── docs/index.html  ← 生成物。GitHub Pagesがこれを配信する
├── .staticrypt.json ← 暗号化のソルト（自動生成。消さない）
└── README.md
```

## 毎回の更新手順（3ステップ）

### 1. 動画IDと文言を差し替える

`src/index.html` の下の方にある `EPISODE` を書き換える：

```js
const EPISODE = {
  videoId: "XXXXXXXXXXX",   // https://www.youtube.com/watch?v=XXXXXXXXXXX の XXXXXXXXXXX
  title:   "paters club RADIO 第1回",
  date:    "2026.08",
  desc:    "今回の内容...",
};
```

※ YouTube側の設定：限定公開 ＋ 「埋め込みを許可」がONになってること（デフォルトON）

### 2. 暗号化ビルド

```bash
cd "バナーや企画/ラジオ企画/radio-page"
./build.sh '会員に配るパスワード'
```

→ `docs/index.html` が生成される。パスワードはファイルには保存されない（コマンドで渡すだけ）。

### 3. GitHub に push

```bash
git add .
git commit -m "radio: 第N回更新"
git push
```

数十秒〜1分で GitHub Pages に反映される。

---

## 初回だけ：GitHub Pages のセットアップ

1. GitHub で新しいリポジトリを作る
   - GitHub **Free プランは Public リポでないと Pages が使えない**。Public でOK（中身は暗号化済みなので、リポを見られても動画IDは分からない）
   - Private にしたい場合は Pro プラン（月$4）が必要
2. このフォルダをそのリポに push：
   ```bash
   cd "バナーや企画/ラジオ企画/radio-page"
   git init
   git add .
   git commit -m "init radio page"
   git branch -M main
   git remote add origin https://github.com/<ユーザー名>/<リポ名>.git
   git push -u origin main
   ```
3. GitHub のリポ画面 → **Settings → Pages**
   - Source: **Deploy from a branch**
   - Branch: **main** / フォルダ: **/docs** → Save
4. 1〜2分待つと `https://<ユーザー名>.github.io/<リポ名>/` で見れる
5. このURLとパスワードを会員限定チャネル（LINE等）で配布

## パスワードを変えたいとき

`./build.sh '新しいパス'` して push するだけ。前のパスは即使えなくなる。

## 「次回から入力を省略」チェック

パス入力画面のチェックを入れると30日間その端末では入力不要になる（ハッシュ化した値をブラウザに保存）。
日数を変えたいときは `build.sh` の `--remember 30` を変更。

## 注意

- パスは共通なので「URL＋パス」がセットで回されたら見られる。守れるのは「うっかり流出・検索経由」レベル
- パス入力後のページはソースに動画IDが出るので、そこから YouTube 直リンクを取ることは可能（限定公開URLを配るのと同じ状態）
- ガチで会員1人1人に紐付けたい場合はアプリ内実装が必要
