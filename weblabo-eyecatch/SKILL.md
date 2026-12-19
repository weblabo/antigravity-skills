---
name: "weblabo-eyecatch"
description: "WebLabo（weblabo.net）の記事作成・下書き登録・既存記事のアイキャッチ生成や差し替えを行うときに必ず使う。規定の 1200×675 方眼カード＋15色テーマ＋右枠イラスト形式を scripts/eyecatch-generator.mjs で生成し、既存素材に無い場合のみ image-generator（Nano Banana）で右枠イラスト素材を作成する手順とコントラスト・公開日時維持ルールを定める。"
---

# WebLabo Eyecatch Generator

WebLabo ブログ記事のアイキャッチ画像（`1200×675` PNG）を規定デザインで一貫して生成するためのスキル。

## 基本ルール

- **規定スクリプトを必ず使用する**: 原則 `scripts/eyecatch-generator.mjs` で生成する。ユーザーから別デザインの明示指示がある場合を除き、アイキャッチ全体を `image-generator`（Nano Banana）で別デザインとして直接生成しない。
- **実行ディレクトリ**: `satori` と `@cf-wasm/resvg` はプロジェクト側の `node_modules` から解決する。`weblabo-site` など該当パッケージがインストールされたワークスペースのカレントディレクトリから実行する（別ディレクトリから実行する場合は環境変数 `EYECATCH_WORKSPACE` にワークスペースパスを指定する）。
- **コントラスト比**: バッジ・タグの文字色と背景色のコントラスト比は **4.5:1 以上** を維持する（背景色が変化する素材を使う場合は最悪値でも基準を満たすことを確認する）。
- **アップロード手順**: 生成した画像は MCP の `media_upload`（base64）ではなく **EmDash CLI** でアップロードする。
  ```powershell
  npx emdash media upload "<output.png>" --url https://weblabo.net --alt "<代替テキスト>" --json
  ```
- **既存記事の差し替え**: 公開済み記事のアイキャッチを差し替える場合は、事前に `publishedAt` を控え、差し替え後も同じ値であることを必ず確認する。
  - サイト上の表示・`og:image` は即時更新されるが、投稿済み Bluesky の画像（Blob 埋め込み）は更新されない。投稿済み X のカード画像は X 側の OGP キャッシュが残る。

## コマンドの書式

```powershell
node "$env:USERPROFILE\.gemini\config\skills\weblabo-eyecatch\scripts\eyecatch-generator.mjs" `
  --title="行1|行2|行3" `
  --badge="バッジ名" `
  --categories="web,news" `
  --tags="emdash,cloudflare" `
  --illu="launch" `
  --out="<出力先>.png"
```

### 主なオプション

| オプション | 必須 | 説明 |
| --- | --- | --- |
| `--title` | 必須 | タイトル本文。`\|` 区切りで改行（2〜3行目安）。最長文字数に応じてフォントサイズを自動調整（50 / 56 / 64px） |
| `--out` | 必須 | 出力 PNG ファイルパス |
| `--badge` | 任意 | 左上バッジのラベル（既定値: `WebLabo`） |
| `--categories` | 任意 | カンマ区切りの EmDash カテゴリスラッグ |
| `--tags` | 任意 | カンマ区切りの EmDash タグスラッグ |
| `--theme` | 任意 | 15色テーマ名を明示指定して自動判定を上書き |
| `--urgent` | 任意 | `true` で `red`（緊急情報）テーマを選択 |
| `--illu` | 任意 | 同梱素材名（拡張子なし。既定値: `ui`） |
| `--illu-path` | 任意 | 外部のイラスト画像パスを直接指定（`--illu` より優先） |
| `--brand` | 任意 | 左下ブランド表記（既定値: `WebLabo`） |

## 15色テーマと自動判定の優先順

`resolveThemeFromTaxonomies` は以下の優先順でテーマを決定する。

1. `red` — 緊急情報・障害（`--urgent=true` / `urgent` / `emergency`）
2. `orange` — セキュリティ（`security`）
3. `purple` — AI・自動化（`ai`）
4. `sky` — SEO・AIO・アクセス解析（`seo-aio` / `analytics`）
5. `amber` — Cloudflare・サーバー・ドメイン（`cloudflare` / `server` / `domain-dns`）
6. `coral` — UI/UX・デザイン・フォント・アクセシビリティ（`ui-ux` / `design` / `font` / `accessibility` / `usability`）
7. `teal` — Astro・フロントエンド・CSS・HTML（`astro` / `frontend` / `css` / `html`）
8. `emerald` — 使い方・設定（`how-to`）
9. `slate` — EmDash・CMS（`emdash` / `cms`）
10. `navy` — アプリ開発・GitHub・JavaScript（`development` / `javascript` / `github`）
11. `rose` — レビュー・書籍・ガジェット・ゲーム（`books` / `gadget` / `game` / `review` / `desk-setup`）
12. `teal` — Web制作カテゴリ（`web`）
13. `charcoal` — 上記以外（標準）

予備カラー（`--theme` で明示指定可能）: `lime`、`indigo`、`gold`

## 同梱イラスト素材（`scripts/eyecatch-assets/`）

現在 16 種の `.jpg` 素材が同梱されている。

- `analytics` — アクセス解析・グラフ
- `autopost` — SNS 自動投稿・配信
- `carousel` — カルーセル・カード表示
- `cli` — CLI・コマンドライン
- `dns` — DNS・ドメイン設定
- `email` — メール・問い合わせ・通知
- `font` — フォント・タイポグラフィ
- `launch` — リリース・公開・ロケット
- `locale` — 多言語・ローカライズ
- `oauth` — OAuth・認証連携
- `plugin` — プラグイン・拡張機能
- `search` — 検索・AI Search
- `speed` — 高速化・パフォーマンス
- `ssl` — SSL/TLS・暗号化
- `ui` — UI・管理画面（既定）
- `waf` — WAF・セキュリティ防御

### 新規イラスト素材を作る場合

上記 16 種に合う素材が無い場合のみ、`image-generator`（Nano Banana）で **右枠専用の白背景・正方形イラスト素材** を生成する。

- 条件: 純白背景（`#FFFFFF`）、正方形（1:1）、フラットでシンプルな技術系イラスト、テキスト文字は原則入れない
- 生成した画像は `--illu-path="<生成画像パス>"` で直接渡す（今後も再利用する汎用素材であれば `scripts/eyecatch-assets/<name>.jpg` として保存して本 SKILL.md の一覧にも追記する）

## 確認チェックリスト

1. 生成した PNG を視覚確認し、タイトルの改行・文字切れ・イラストの収まりを確認する。
2. バッジ文字と背景のコントラスト比が 4.5:1 以上であることを確認する。
3. EmDash CLI でアップロードし、記事の `featured_image` に紐付ける。
4. 既存記事の場合は `publishedAt` が変更前と一致していることを確認する。

---
最終更新: 2026-12-20
