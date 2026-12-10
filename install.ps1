# Connects dot-agent to Claude Code on this machine. Safe to run again.
$ErrorActionPreference = "Stop"
$utf8 = New-Object System.Text.UTF8Encoding($false)
$repo = $PSScriptRoot
$claude = Join-Path $HOME ".claude"
New-Item -ItemType Directory -Force $claude | Out-Null

# 1. one import line in the user CLAUDE.md
$memory = Join-Path $claude "CLAUDE.md"
$line = "@" + (Join-Path $repo "CLAUDE.md").Replace("\", "/").Replace(" ", "\ ")
$text = ""
if (Test-Path $memory) { $text = [IO.File]::ReadAllText($memory, $utf8) }
if (-not $text.Contains($line)) {
    if ($text) { Copy-Item $memory "$memory.bak" -Force }
    [IO.File]::WriteAllText($memory, ($text.TrimEnd() + "`n`n" + $line + "`n").TrimStart(), $utf8)
    Write-Host "rules : import line added to $memory"
} else { Write-Host "rules : already imported" }

# 2. the skills (edit them here, not in the copies)
foreach ($skill in Get-ChildItem (Join-Path $repo "skills") -Directory) {
    $target = Join-Path $claude "skills\$($skill.Name)"
    New-Item -ItemType Directory -Force $target | Out-Null
    Copy-Item (Join-Path $skill.FullName "*") $target -Recurse -Force
    Write-Host "skill : $target"
}
if (-not (Test-Path (Join-Path (Split-Path $repo -Parent) "pcb-agent-kit"))) {
    Write-Warning "pcb-agent-kit not found beside dot-agent: git clone https://github.com/Hai2111/pcb-agent-kit"
}
Write-Host "Done. Start a new Claude Code session to load Dot."
