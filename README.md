# antigravity-skills

自作および外部の Antigravity / Codex 共用スキルを管理するリポジトリです。

## 収録スキル

### ゲーム

- [srpg-godot-development](./game/srpg-godot-development/SKILL.md) — Godot製ヘックスSRPGのGDScript実装、共通化、回帰テスト
- [srpg-code-review](./game/srpg-code-review/SKILL.md) — ヘックスSRPGの仕様・戦闘・セーブ・画面遷移の独立レビュー
- [srpg-ui-design](./game/srpg-ui-design/SKILL.md) — srpg-for-godot 専用。日本語の戦闘HUD、タイトル、ステータス、設定の設計と操作検証
- [game-ui-ux](./game/game-ui-ux/SKILL.md) — ゲームの情報設計、戦術プレビュー、コントローラー操作。[MIT](./game/game-ui-ux/LICENSE) [配布元](https://github.com/parodyband/game-ui-ux/tree/f36ba36201ff210b365e4e8e8b0f184dae76f551/skills/game-ui-ux)
- [godot-ui-control](./game/godot-ui-control/SKILL.md) — Godot 4 のレイアウト、テーマ、フォーカス制御。[Apache-2.0](./game/godot-ui-control/LICENSE)・[NOTICE](./game/godot-ui-control/NOTICE) [配布元](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/2edd54a2af7234030770e862b155057df79988be/skills/godot/godot-ui-control)
- [directing-game-visuals](./game/directing-game-visuals/SKILL.md) — 構図、配色、演出によるゲーム状態の伝達。[MIT](./game/directing-game-visuals/LICENSE) [配布元](https://github.com/abagames/agentic-gamedev-skills/tree/85d072d6237d8b4531fcdb31ca6fe3d413d11200/.agents/skills/directing-game-visuals)

### 開発

- [source-code-editor-skill](./development/source-code-editor-skill/SKILL.md) — `./src` 配下の設計・実装と品質エンジニアリング規範
- [code-refactoring-standard](./development/code-refactoring-standard/SKILL.md) — CSS/JS/HTML のリファクタリング規範
- [development-workflow-skill](./development/development-workflow-skill/SKILL.md) — Git 運用・コミット規約・リリースエンジニアリング標準作法

### Web・CMS

- [a11y-exam](./web/a11y-exam/SKILL.md) — ウェブアクセシビリティ適合試験（JIS X 8341-3:2016 レベルAA）
- [building-joruri-cms-site](./web/building-joruri-cms-site/SKILL.md) — Joruri CMSの構成設計、MCP経由のサイト構築、記事取込、公開確認
- [design-system-skill](./web/design-system-skill/SKILL.md) — 「Design without code」のモダン UI デザインシステム
- [emdash-contributing](./web/emdash-contributing/SKILL.md) — EmDash 本体（emdash-cms/emdash フォーク）の事前調査、ローカル環境構築、Feature Plan / RFC / Direct PR 作成手順
- [weblabo-site-ops](./web/weblabo-site-ops/SKILL.md) — WebLabo（EmDash CMS）の記事作成・品質/重複防止基準・メディアアップロード・画面キャプチャ・デプロイ後確認の運用手順

### 文書・調査

- [documentation-standard](./documents/documentation-standard/SKILL.md) — 日本の公的コンテキスト向け文書構成基準（CONTRIBUTING.md 準拠）
- [research-best-practices](./documents/research-best-practices/SKILL.md) — 自治体サイトの構造と CMS 判定パターンのリサーチ手法
- [write-cms-manual](./documents/write-cms-manual/SKILL.md) — 各種CMSの操作マニュアル作成・更新・校正

### メディア

- [weblabo-eyecatch](./media/weblabo-eyecatch/SKILL.md) — WebLabo 記事アイキャッチ生成（15色テーマ・方眼カード＋右枠イラスト、スクリプト・素材同梱）
- [ymm4-video-production](./media/ymm4-video-production/SKILL.md) — YMM4（ずんだもん・四国めたん）解説・実況動画の制作ワークフローと品質基準

## 別PCでのセットアップと旧配置からの移行（Windows）

クローンまたは更新後、リポジトリ直下で PowerShell から実行します。

```powershell
./setup-skills.ps1 -WhatIf
./setup-skills.ps1
```

各ジャンル直下の SKILL.md を持つフォルダを検出し、Antigravity の `~/.gemini/config/skills/` と Codex の `~/.codex/skills/` にスキル名でジャンクションを作成します。分類名は呼び出しに含めません。

旧配置の同名ジャンクションは、このクローンの旧パスを指す場合だけ更新します。別の参照先や実フォルダと競合する場合は停止します。以前から利用中の別PCでも、更新後に一度実行してください。スキル一覧が更新されない場合は新しいセッションで確認してください。

## ライセンス

外部スキルには上記の各ライセンスが適用されます。自作スキルおよびスクリプトは [MIT License](./LICENSE) のもとで公開されています。
