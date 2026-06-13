param([string]$Template = "core", [string]$Dest = ".")
# Uso: powershell -ExecutionPolicy Bypass -File install.ps1 core .
$Here = Split-Path -Parent $PSScriptRoot
$Src  = Join-Path $Here $Template
if (-not (Test-Path $Src)) { Write-Error "Template '$Template' nao existe em $Src"; exit 1 }

if (Test-Path (Join-Path $Dest "CLAUDE.md")) {
  Write-Host "AVISO: ja existe um CLAUDE.md na raiz de '$Dest'."
  Write-Host "Instalacao e pra projeto novo. Pra atualizar use /atualizar-sistema."
  $ok = Read-Host "Continuar mesmo assim? (s/N)"; if ($ok -ne "s") { exit 1 }
}

Write-Host "Instalando FeedOS ($Template) na raiz de: $Dest"
New-Item -ItemType Directory -Force -Path (Join-Path $Dest ".claude\skills") | Out-Null
Copy-Item -Recurse -Force (Join-Path $Src ".claude\skills\*") (Join-Path $Dest ".claude\skills")
Get-ChildItem -Force $Src | Where-Object { $_.Name -ne ".claude" } | ForEach-Object {
  Copy-Item -Recurse -Force $_.FullName (Join-Path $Dest $_.Name)
}
Write-Host "Pronto. Abra esta pasta no Claude Code/Codex e rode /instalar."
