# 自作スキル管理ルール（antigravity-skills）

自作の Antigravity / Codex 共用スキルを追加・更新する際は、以下のルールに従ってください。

## 1. 配置先

- スキル本体は必ずこのリポジトリ配下（`./<skill-name>/`）に配置する。
- `~/.gemini/config/skills/` や `~/.codex/skills/` に実体ファイルを直接作成・コピーしない。
- 公開リポジトリのため、スキルやドキュメント内に PC 固有のユーザー名を含む絶対パス（`C:\Users\<user>\...`）や個人情報を記載しない（`%USERPROFILE%` や `~`、相対パスを使用する）。

## 2. ジャンクション（リンク）の作成

新規スキルを追加した際は、Antigravity と Codex の両方で認識されるよう、以下の2箇所に **Junction（ジャンクション）** を作成する。

```powershell
$repo = "$env:USERPROFILE\Documents\github\antigravity-skills"
$skillName = "<skill-name>"
$target = Join-Path $repo $skillName

foreach ($skillsDir in @("$env:USERPROFILE\.gemini\config\skills", "$env:USERPROFILE\.codex\skills")) {
    New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
    $link = Join-Path $skillsDir $skillName
    if (-not (Test-Path $link)) {
        New-Item -ItemType Junction -Path $link -Target $target | Out-Null
    }
}
```

## 3. ドキュメント更新と GitHub への反映

- 新規スキル追加時は `README.md` の「収録スキル」にスキル名と概要を追記する。
- スキルの新規追加・既存スキルの修正を行った場合は、必ず `git add` / `git commit` / `git push origin main` を実行し、GitHub リポジトリへ反映して最新に保つ。
