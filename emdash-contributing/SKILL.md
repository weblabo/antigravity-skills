---
name: "emdash-contributing"
description: "EmDash CMS 本体（emdash-cms/emdash フォーク）へのコントリビュート時に使う。既存 PR・提案の重複調査、Feature Plan / RFC / Direct PR の判定、ローカル検証環境（demos/simple）の構築と確認、PR 作成までの標準手順を定義する。"
---

# EmDash Contributing Workflow

EmDash モノレポ（`emdash-cms/emdash` のフォーク）でソース修正・翻訳・設計提案を行い、Pull Request を作成するための標準手順です。対象リポジトリの `CONTRIBUTING.md`・`proposals/README.md`・`AI_POLICY.md` が更新されている場合は、常にリポジトリ内の最新記述を優先してください。

## 1. 事前調査（重複・競合チェック）

作業を始める前に、同じ修正・翻訳・機能がすでに提案・実装・統合されていないかを必ず確認します。

```powershell
# 既存 PR（Open / Closed / Merged）の検索
gh pr list --repo emdash-cms/emdash --state all --search "<キーワード>" --limit 30 --json number,title,state,url,mergedAt

# 既存 Issue の検索
gh issue list --repo emdash-cms/emdash --state all --search "<キーワード>" --limit 20 --json number,title,state,url

# 既存の Design Proposal（Feature Plan / RFC）の検索
git grep -i "<キーワード>" proposals/
```

- 重複する Open PR や、すでに上位の承認済み RFC に統合された機能が見つかった場合は、新規 PR を作らず既存 PR／RFC の方針に従います。

## 2. PR プロセスの選択（`proposals/README.md` 準拠）

| 変更内容 | 手順 | テンプレート / 備考 |
| :--- | :--- | :--- |
| バグ修正（回帰根拠あり）、翻訳（`messages.po`）、ドキュメント、テスト、振る舞いを変えないリファクタ／性能改善、雑務 | **Direct PR**（直接実装 PR） | `.github/PULL_REQUEST_TEMPLATE.md` を使用 |
| 既存アーキテクチャに沿う限定的・追加的な新機能 | **Feature Plan PR** → 承認マージ後に実装 PR | `proposals/feature-plan-template.md` をコピーして `proposals/<descriptive-name>.md` を作成（事前 Discussion は任意） |
| 公開 API・保存データ形式・プラグイン面・互換性・複数パッケージ・セキュリティ境界に影響する変更 | **RFC PR** → 7日以上の公開レビュー・承認後に実装 PR | 先に Ideas Discussion を立て、`proposals/rfc-template.md` を使用 |

### Design PR（Feature Plan / RFC）の重要ルール
- 小規模な機能であっても、例外なく **Design PR のマージ（`status: accepted`）が実装 PR の前提** になります。未承認のドラフト実装 PR は作成しません。
- Design PR には **`proposals/` 配下のドキュメントのみ** を含め、実装コードは混ぜません（ローカルやフォークでの試作結果へのリンクは推奨されます）。
- PR テンプレートは `.github/PULL_REQUEST_TEMPLATE/design.md` を使い、PR タイトルの先頭に `design:` を付けます。
- マージ時に `proposals/README.md` の Proposal index 表へ追記します。
- **承認確認**: PR 上の `Approval status` コメントおよび `Human Maintainer approval` チェックで Maintainer の Approve を確認します（Feature Plan は作者以外の人間 Maintainer 1名の承認が必要）。承認後に `status: accepted` と Proposal index を更新し、**Design PR がマージされた時点**で実装 PR の提出が可能になります。
- **人間操作の必須範囲（`AI_POLICY.md` 準拠）**: Design PR の作成、および Design PR・Issue・Discussion へのコメント／返信は **必ず人間が手動で行います**（AI エージェントはプロポーザル本文作成・ローカル検証・人間の明示的承認後のブランチプッシュまで）。

## 3. ローカル環境構築と動作確認

### 3.1 前提環境（Windows）
- **Node.js**: `22.23.4+` または `24+`
- **pnpm**: `10+`
  - `corepack enable` が `Program Files\nodejs` への権限エラー（`EPERM`）で失敗する場合は、ユーザー領域の npm グローバル bin に配置します：
    ```powershell
    corepack enable --install-directory "$env:APPDATA\npm" pnpm
    ```

### 3.2 初回セットアップ（ルートで実行）
最初の起動や型チェックの前に、必ずルートでビルドを行います。

```powershell
pnpm install
pnpm build
```

### 3.3 ローカル確認サーバー（`demos/simple`）
Cloudflare アカウント不要で **Node.js + SQLite** で動作します。

```powershell
cd demos\simple
pnpm dev
```

- **公開画面**: `http://localhost:4321/`
- **管理画面**: `http://localhost:4321/_emdash/admin`
- **開発用ログインバイパス**（パスキー認証をスキップして管理者ログイン）:
  `http://localhost:4321/_emdash/api/setup/dev-bypass?redirect=/_emdash/admin`
- **SQLite DB リセット**: サーバー停止後に `demos/simple/` 内の `data.db`, `data.db-wal`, `data.db-shm` を削除します。

### 3.4 パッケージ編集時の反映
- **`packages/core` を編集する場合**: 別ターミナルで `cd packages/core; pnpm dev` を並行実行します。
- **管理画面（`packages/admin`）や翻訳（`.po`）を編集する場合**: `cd packages/admin; pnpm build`（`locale:compile` + `tsdown` + `locale:copy`）を実行し、`demos/simple` を再起動して確認します。

## 4. ブランチ運用・検証・PR 作成

### 4.1 ブランチ作成とクリーンアップ
`main` は `upstream/main` と同期したまま保ち、作業用ブランチを切ります。

```powershell
git checkout main
git pull upstream main
git checkout -b <type>/<short-topic>   # 例: feat/..., fix/..., i18n/..., design/...
```

※ `demos/simple` を起動すると `demos/simple/emdash-env.d.ts` が更新されることがあるため、意図しない変更はコミット前に戻します：

```powershell
git checkout -- demos/simple/emdash-env.d.ts
```

### 4.2 プッシュ前チェック
変更対象に応じて必要なチェックを実行します（翻訳 PR 以外では `messages.po` を変更しません）。

```powershell
pnpm build
pnpm typecheck
pnpm lint
pnpm format
pnpm test
pnpm test:e2e
```

- Windows 上でビジュアル回帰テスト（`EMDASH_VISUAL=1 pnpm test:e2e visual-regression`）を実行した場合、生成される `*-win32.png` はコミットに含めないでください（CI の基準は `*-chromium-linux.png`）。

### 4.3 PR 作成と AI 開示ルール
フォーク（`origin`）へプッシュし、`emdash-cms/emdash` の `main` 向けに PR を作成します。

```powershell
git push -u origin <branch-name>
# 実装 PR（人間の明示的承認後）。Design PR は AI_POLICY.md により人間が手動で作成する。
gh pr create --repo emdash-cms/emdash --base main --head <your-org-or-user>:<branch-name> --title "..." --body-file ...
```

- AI ツールを使用してコード・文書・翻訳を作成した場合は、人間がレビュー・動作確認を行ったうえで、PR テンプレートの **AI assistance** 欄に使用したモデル／ツール名を必ず明記します。
- `AI_POLICY.md` により、Design PR の作成および Design PR・Issue・Discussion へのコメント投稿は AI エージェントが代行せず、必ず人間が行います。

### 4.4 CLA 署名（初回 PR 時・Design PR 含む）
- 初回 PR（Design PR を含む）を作成すると、Cloudflare CLA の `CLAssistant` チェックが `FAILURE`（`cla: needed` ラベル）になります。
- [Cloudflare CLA](https://www.cloudflare.com/cla/) の内容を確認したうえで、**コントリビューター本人の GitHub アカウントから手動で** 対象 PR に次の一文をコメントします（法的同意かつ `AI_POLICY.md` の制約により、AI エージェントは代行しません）：
  ```text
  I have read the CLA Document and I hereby sign the CLA
  ```
- 数秒後に `CLAssistant` が `SUCCESS` となり、`cla: signed` ラベルへ切り替わります。GitHub アカウント単位で一度署名すれば、以降の実装 PR 等では再署名不要です。
