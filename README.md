# antigravity-skills

自作の Antigravity / Codex 共用スキルを管理するリポジトリです。

## 収録スキル

- `a11y-exam` — ウェブアクセシビリティ適合試験（JIS X 8341-3:2016 レベルAA）
- `write-cms-manual` — 各種CMSの操作マニュアル作成・更新・校正
- `building-joruri-cms-site` — Joruri CMSの構成設計、MCP経由のサイト構築、記事取込、公開確認
- `code-refactoring-standard` — CSS/JS/HTML のリファクタリング規範
- `design-system-skill` — 「Design without code」のモダン UI デザインシステム
- `development-workflow-skill` — Git 運用・コミット規約・リリースエンジニアリング標準作法
- `documentation-standard` — 日本の公的コンテキスト向け文書構成基準（CONTRIBUTING.md 準拠）
- `emdash-contributing` — EmDash 本体（emdash-cms/emdash フォーク）の事前調査、ローカル環境構築、Feature Plan / RFC / Direct PR 作成手順
- `research-best-practices` — 自治体サイトの構造と CMS 判定パターンのリサーチ手法
- `source-code-editor-skill` — `./src` 配下の設計・実装と品質エンジニアリング規範
- `weblabo-eyecatch` — WebLabo 記事アイキャッチ生成（15色テーマ・方眼カード＋右枠イラスト、スクリプト・素材同梱）
- `weblabo-site-ops` — WebLabo（EmDash CMS）の記事作成・メディアアップロード・画面キャプチャ・デプロイ後確認の運用手順
- `ymm4-video-production` — YMM4（ずんだもん・四国めたん）解説・実況動画の制作ワークフローと品質基準

## 別PCでのセットアップ（Windows）

クローン後、Antigravity（`~/.gemini/config/skills/`）と Codex（`~/.codex/skills/`）の両方にジャンクションを作成します。

```powershell
$repo = "$env:USERPROFILE\Documents\github\antigravity-skills"
$targets = @(
    "$env:USERPROFILE\.gemini\config\skills",
    "$env:USERPROFILE\.codex\skills"
)

foreach ($skillsDir in $targets) {
    New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
    Get-ChildItem $repo -Directory | Where-Object { $_.Name -ne ".git" } | ForEach-Object {
        $link = Join-Path $skillsDir $_.Name
        if (-not (Test-Path $link)) {
            New-Item -ItemType Junction -Path $link -Target $_.FullName | Out-Null
        }
    }
}
```

## ライセンス

本リポジトリのスキルおよびスクリプトは [MIT License](./LICENSE) のもとで公開されています。
