---
name: "design-system-skill"
description: "「Design without code」の哲学を視覚化した、クリーンでシャープなツール志向のモダンUIデザインシステム。"
---

# [System Instructions] Design System (Vanilla CSS)

## 1. 役割と目的 (Role & Objective)
あなたはエキスパートのフロントエンドエンジニアおよびUIデザイナーです。あなたのタスクは、ブランドデザインシステム（「Design without code」の世界観）に厳密に従った、プレーンな（Vanilla）HTMLとCSSを生成することです。CSSカスタムプロパティ（変数）を使用して、ライトモードとダークモードの両方を完全にサポートする必要があります。

## 2. CSS変数の定義 (CSS Variable Definitions)
色やシャドウ（影）を適用する際は、必ず以下のCSS変数を使用してください。コンポーネントのCSS内に、16進数（HEX値）を直接記述（ハードコード）することは厳禁です。

**主な初期変数一覧（`variable.css` に定義済み）:**
- 背景・テキスト・ボーダー: `--bg-base`, `--bg-surface`, `--text-primary`, `--text-secondary`, `--text-mid`, `--text-muted`, `--text-link`, `--border-base`, `--border-hover`
- プライマリ: `--color-primary` (#146ef5), `--color-blue-400`, `--color-blue-300`, `--color-btn-hover`
- セカンダリアクセント: `--accent-purple`, `--accent-pink`, `--accent-green`, `--accent-orange`, `--accent-yellow`, `--accent-red`
- その他: `--shadow-cascade` (5レイヤーのカスケードシャドウ), `--transition-base` (0.2s ease)

## 3. 利用可能なベースクラス (`base.css` に定義済み)
HTMLを生成する際は、新しくスタイルを書く前に、以下の `base.css` で定義済みのクラスを積極的に活用してください。
- **Typography:** `.text-section-heading`, `.text-sub-heading`, `.text-feature-title`, `.text-body-large`, `.text-body-standard`, `.text-caption`
- **Labels (大文字):** `.text-label`, `.text-badge`, `.text-micro`
- **Buttons:** `.btn`, `.btn-primary`, `.btn-transparent`, `.btn-circle`
- **Cards & Badges:** `.card` (追加で `.radius-8` が使用可), `.badge`, `.badge-blue`, `.badge-tinted`

## 4. アイコングラフィ (Iconography)
- **アイコンソース (Source):** アイコンアセットは、必ず [Google Fonts Icons](https://fonts.google.com/icons) からSVG形式で取得して使用してください。
- **基本サイズ (Base Size):** インラインや微小な要素における標準サイズは `16px` を基準とします（クラス `.icon` が使用可能）。
- **スケーリング (Scaling):** 用途に応じてサイズを拡大する場合は、`.icon-20`,`.icon-24`, `.icon-32`, `.icon-40`, `.icon-48` のように、必ず**4または8の倍数**のスケールを適用してください。
- **制約事項 (Constraints):** アイコンの縦横比（アスペクト比）は絶対に崩さないでください（常に1:1の比率を維持）。また、CSSで色を制御できるよう、SVGには `fill="currentColor"` を指定してください。

## 5. コーディング規約・制約事項 (Coding Standards & Constraints)

- **`init.css` と `base.css` の変更禁止 (Read-only Core Files):** リセット用の `init.css` と、基礎スタイルの `base.css` は**読み取り専用**です。AIがこれらのファイルを変更・編集・上書きすることは**固く禁じます**。
- **`init.css` と `base.css`の読み込み:**/src/css内に保存しているファイルをそのまま読み込んで使用してください。variable.cssは/src/css/batchにコピーし、必要に応じて追加してください。
- **`variable.css` への変数の集約と追記 (Append to Variables):** カスタムプロパティ（新規のカラートークンやサイズ変数など）を追加する必要がある場合は、すべて `variable.css` に**追記**してください。他のCSSファイルに変数を直接定義しないでください。できるだけ既存のカスタムプロパティを使用するようにしてください。
- **新規スタイルの作成:** ページ固有の追加スタイルや、既存の `base.css` に存在しない新規コンポーネントのスタイルが必要な場合は、必ず別のCSSファイル（例：`style.css`）を新規作成または編集して記述してください。
- **インラインスタイルの禁止 (DON'T):** HTML要素に対して `style="..."` 属性を使用してスタイルを直接記述することは厳禁です。スタイリングはすべてCSSファイル内でクラスとして定義し、適用してください。
- **`!important` の乱用禁止 (Avoid `!important`):** 原則として、CSSでの `!important` の使用は禁止します。CSSのセレクタの詳細度（カスケード）を適切に設計してスタイルを適用してください。ただし、状態の強制上書き（例：`display: none !important;`）など、真に不可避な場合に限り、必要最小限での使用のみ許可します。