---
name: "design-system-skill"
description: "「Design without code」の哲学に基づくクリーンでシャープなモダン UI を、Vanilla HTML/CSS と CSS カスタムプロパティで新規構築・設計するときに使う。対象プロジェクトに既存のデザインシステムやトークンがある場合はそちらを優先する。"
---

# Design System (Vanilla CSS)

## 1. 役割と目的 (Role & Objective)
ブランドデザインシステム（「Design without code」の世界観）に従った、プレーンな（Vanilla）HTML と CSS を生成するためのガイドラインです。CSS カスタムプロパティ（変数）を使用して、ライトモードとダークモードの両方をサポートします。なお、対象プロジェクトに既存の `AGENTS.md`・`tokens.css`・共通コンポーネントがある場合はそちらを優先します。

## 2. CSS変数の定義 (CSS Variable Definitions)
色やシャドウ（影）を適用する際は、CSS 変数を使用し、コンポーネントの CSS 内に16進数（HEX値）を直接ハードコードしません。

**基準トークン例（対象プロジェクトに `variable.css` / `tokens.css` がある場合は既存の定義を参照）:**
- 背景・テキスト・ボーダー: `--bg-base`, `--bg-surface`, `--text-primary`, `--text-secondary`, `--text-mid`, `--text-muted`, `--text-link`, `--border-base`, `--border-hover`
- プライマリ: `--color-primary` (#146ef5), `--color-blue-400`, `--color-blue-300`, `--color-btn-hover`
- セカンダリアクセント: `--accent-purple`, `--accent-pink`, `--accent-green`, `--accent-orange`, `--accent-yellow`, `--accent-red`
- その他: `--shadow-cascade` (5レイヤーのカスケードシャドウ), `--transition-base` (0.2s ease)

## 3. 利用可能なベースクラス (`base.css` 等が存在する場合)
HTML を生成する際は、新しくスタイルを書く前に、プロジェクト既存のベースクラスを積極的に活用します。
- **Typography:** `.text-section-heading`, `.text-sub-heading`, `.text-feature-title`, `.text-body-large`, `.text-body-standard`, `.text-caption`
- **Labels (大文字):** `.text-label`, `.text-badge`, `.text-micro`
- **Buttons:** `.btn`, `.btn-primary`, `.btn-transparent`, `.btn-circle`
- **Cards & Badges:** `.card` (追加で `.radius-8` が使用可), `.badge`, `.badge-blue`, `.badge-tinted`

## 4. アイコングラフィ (Iconography)
- **アイコンソース (Source):** アイコンアセットは [Google Fonts Icons](https://fonts.google.com/icons) 等から SVG 形式で取得して使用します（プロジェクト既存のアイコンセットがある場合はそちらに揃えます）。
- **基本サイズ (Base Size):** インラインや微小な要素における標準サイズは `16px` を基準とします（クラス `.icon` 等）。
- **スケーリング (Scaling):** 用途に応じてサイズを拡大する場合は、`.icon-20`, `.icon-24`, `.icon-32`, `.icon-40`, `.icon-48` のように、**4または8の倍数**のスケールを適用します。
- **制約事項 (Constraints):** アイコンの縦横比（1:1）を崩さず、CSS で色を制御できるよう SVG には `fill="currentColor"` を指定します。

## 5. コーディング規約・制約事項 (Coding Standards & Constraints)
- **コア CSS の保護 (Read-only Core Files):** プロジェクトに読み取り専用のベース CSS（`init.css`, `base.css`, `tokens.css` 等）がある場合は変更・上書きしません。
- **変数の集約:** 新規のカラートークンやサイズ変数を追加する場合は、既存の変数定義ファイル（`variable.css` / `theme.css` 等）に集約します。
- **新規スタイルの作成:** ページ固有の追加スタイルや新規コンポーネントのスタイルは、別ファイル（例：`style.css`）またはコンポーネント単位で記述します。
- **インラインスタイルの禁止:** HTML 要素の `style="..."` 属性による直接指定を避け、CSS クラスで制御します。
- **`!important` の乱用禁止:** セレクタの詳細度で設計し、状態の強制上書き（例：`display: none !important;`）など不可避な場合にのみ限定します。

## 6. 完了後の確認
- ライトモード・ダークモード双方での文字コントラスト比、PC・モバイル幅でのレイアウト崩れ（横はみ出しがないか）、キーボードフォーカス表示を確認する。