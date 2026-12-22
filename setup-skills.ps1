# Run from a Windows clone after pulling the repository.
[CmdletBinding(SupportsShouldProcess)]
param()
$ErrorActionPreference = 'Stop'
$roots = @("$HOME/.codex/skills", "$HOME/.gemini/config/skills")
$skills = @(Get-ChildItem -LiteralPath $PSScriptRoot -Directory | ForEach-Object {
    Get-ChildItem -LiteralPath $_.FullName -Directory |
        Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf }
})
if (!$skills.Count -or ($skills | Group-Object Name | Where-Object Count -gt 1)) {
    throw 'Missing skills or duplicate skill name.'
}
$changes = foreach ($root in $roots) {
    foreach ($skill in $skills) {
        $path = Join-Path $root $skill.Name
        $entry = Get-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
        if ($entry) {
            if ($entry.LinkType -ne 'Junction') { throw "Existing non-junction: $path" }
            if ($entry.Target -eq $skill.FullName) { continue }
            $legacy = Join-Path $PSScriptRoot $skill.Name
            if ($entry.Target -ne $legacy) { throw "Unrelated junction: $path" }
        }
        [pscustomobject]@{ Path=$path; Target=$skill.FullName; Old=$entry }
    }
}
foreach ($item in $changes) {
    if (!$PSCmdlet.ShouldProcess($item.Path, "Link to $($item.Target)")) { continue }
    $parent = Split-Path -Parent $item.Path
    New-Item -ItemType Directory -Path $parent -Force | Out-Null
    if ($item.Old) {
        $current = Get-Item -LiteralPath $item.Path -Force
        if ($current.LinkType -ne 'Junction' -or $current.Target -ne $item.Old.Target) {
            throw "Link changed: $($item.Path)"
        }
        # Nonrecursive removal of the verified old junction only.
        [IO.Directory]::Delete($item.Path)
    }
    try {
        New-Item -ItemType Junction -Path $item.Path -Target $item.Target | Out-Null
    } catch {
        if ($item.Old -and (Test-Path -LiteralPath $item.Old.Target)) {
            New-Item -ItemType Junction -Path $item.Path -Target $item.Old.Target | Out-Null
        }
        throw
    }
}
if (!$WhatIfPreference) {
    foreach ($root in $roots) {
        foreach ($skill in $skills) {
            $link = Get-Item -LiteralPath (Join-Path $root $skill.Name) -Force
            if ($link.Target -ne $skill.FullName -or !(Test-Path -LiteralPath (Join-Path $link.FullName 'SKILL.md'))) {
                throw "Invalid link: $($link.FullName)"
            }
        }
    }
    Write-Output "Verified $($skills.Count) skills in $($roots.Count) locations."
}
