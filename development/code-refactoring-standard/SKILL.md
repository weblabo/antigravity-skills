---
name: "code-refactoring-standard"
description: "CSS/JS/HTML の品質維持とメンテナンス性を向上させるために、コードのリファクタリングやスタイル・DOM構造の整理を行うときに使う。"
---

# Code Refactoring Standard

コードの品質、保守性、および一貫性を維持するための汎用リファクタリングガイドラインです。対象プロジェクトに固有の規約（`AGENTS.md` 等）がある場合はそちらを優先します。

## 1. CSS (Cascading Style Sheets)

### 1.1 `!important` の禁止
- **原則禁止**: 詳細度（Specificity）の設計によってスタイルを制御し、`!important` は使用しない。
- **例外**: ユーティリティクラス（例: `.u-hidden { display: none !important; }`）など、状態を強制的に上書きする必要がある最小限のケースに留める。

### 1.2 変数（CSS Variables）の徹底利用
- **色・フォント・間隔**: プロジェクト既存の変数定義（`tokens.css` / `variable.css` 等）を必ず参照する。
- **マジックナンバーの排除**: `px` 単位や色コードの直接指定を避け、可能な限り定義済みのトークンを使用する。

### 1.3 構造の最適化
- **重複の排除**: 同じ宣言が複数の場所に存在する場合、共通クラス・ヘルパー・変数にまとめる。
- **不要なプロパティの削除**: 空のルールセットや、ブラウザのデフォルトと変わらない冗長な指定を削除する。
- **プロパティの順序**: 視認向上のため、以下の順序を推奨する：
    1. Positioning (`position`, `z-index`, `top`, etc.)
    2. Box Model (`display`, `flex`, `width`, `height`, `margin`, `padding`, `border`)
    3. Typography (`font`, `line-height`, `color`, `text-align`)
    4. Visual (`background`, `opacity`, `transform`, `transition`)

## 2. HTML (HyperText Markup Language)

### 2.1 インラインスタイルの禁止
- **style 属性の排除**: `style="..."` による直接指定を禁止し、外部スタイルシートまたはユーティリティクラス（`u-` 接頭辞等）に移行する。
- **JavaScript によるスタイル変更**: 直接 `el.style.xxx` を書き換えるのではなく、CSS クラスの `classList.add/remove` による状態制御を優先する。

### 2.2 セマンティックな構造
- 適切な HTML5 要素（`main`, `section`, `nav`, `aside`）を使用し、見出し階層構造（`h1`-`h6`）を正しく保つ。

## 3. JavaScript (ES6+)

### 3.1 マジックナンバー・文字列の定数化
- 繰り返し使用される数値や文字列は、クラス上部またはモジュール冒頭で定数（`static` / `const`）として定義する。

### 3.2 DOM 操作の最適化
- 頻繁にアクセスする要素は初期化時にキャッシュし、再検索（`document.getElementById` 等）を避ける。
- `innerHTML` の多用を避け、動的なコンテンツ生成には `template` 要素や `textContent` を適切に使い分ける。

### 3.3 非同期処理
- `async/await` を基本とし、エラーハンドリング（`try/catch`）を必ず含める。

## 4. 変更後の検証
- リファクタリング後は対象プロジェクトの構文チェック・リンター・ビルド・テストを実行し、既存の挙動や表示が崩れていないことを確認する。

---
最終更新: 2026-12-14
