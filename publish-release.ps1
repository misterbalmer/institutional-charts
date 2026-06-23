# Publish institutional-charts GitHub repo + AI Beta Edition 2.2.0 release.
# Prereq: gh auth login (once)
$ErrorActionPreference = "Stop"
$gh = "C:\Program Files\GitHub CLI\gh.exe"
$root = $PSScriptRoot
$msi = "D:\ElbazeTrading\Release2026_v8\_IC\desktop-tauri\src-tauri\target\release\bundle\msi\Institutional Charts_AI_Beta_Edition_2.2.0_x64_en-US.msi"
$tag = "AI_Beta_Edition_2.2.0"
$title = "Institutional Charts — AI Beta Edition 2.2.0 (Windows x64)"

& $gh auth status | Out-Null

if (-not (Test-Path $msi)) {
    throw "MSI not found: $msi"
}

Set-Location $root
if (-not (Test-Path ".git")) {
    git init
    git branch -M main
}

git add README.md PUSH_CHECKLIST.md .gitignore .gitattributes screenshots/
git status
if (git diff --cached --quiet) {
    Write-Host "No staged changes to commit."
} else {
    git commit -m "docs: AI Beta Edition 2.2.0 release README and screenshots"
}

$remotes = git remote 2>$null
if ($remotes -notcontains "origin") {
    & $gh repo create misterbalmer/institutional-charts --public --source=. --remote=origin --push --description "Institutional Charts — Windows releases"
} else {
    git push -u origin main
}

& $gh release view $tag 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host "Release $tag already exists. Upload MSI manually or delete and re-run."
    exit 0
}

& $gh release create $tag `
    --repo misterbalmer/institutional-charts `
    --title $title `
    --notes-file README.md `
    $msi

Write-Host "Done: https://github.com/misterbalmer/institutional-charts/releases/tag/$tag"