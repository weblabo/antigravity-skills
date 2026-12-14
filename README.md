# antigravity-skills

自作の Antigravity 用スキルを管理するリポジトリです。

## 収録スキル

- `a11y-exam` — ウェブアクセシビリティ適合試験（JIS X 8341-3:2016 レベルAA）
- `write-cms-manual` — CMS操作マニュアル作成（Joruri CMS 等）

## 別PCでのセットアップ（Windows）

クローン後、各スキルフォルダへのジャンクションを `~/.gemini/config/skills/` に作成します。

```powershell
$repo = "$env:USERPROFILE\Documents\github\antigravity-skills"
$skillsDir = "$env:USERPROFILE\.gemini\config\skills"
New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null

Get-ChildItem $repo -Directory | Where-Object { $_.Name -ne ".git" } | ForEach-Object {
    $link = Join-Path $skillsDir $_.Name
    if (-not (Test-Path $link)) {
        New-Item -ItemType Junction -Path $link -Target $_.FullName
    }
}
```
