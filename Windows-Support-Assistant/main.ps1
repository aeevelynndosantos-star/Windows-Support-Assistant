$ErrorActionPreference = 'Stop'
$Global:Raiz = $PSScriptRoot
foreach ($p in 'logs','reports') { New-Item -ItemType Directory -Force (Join-Path $Raiz $p) | Out-Null }
. (Join-Path $Raiz 'scripts\comum.ps1')
Get-ChildItem (Join-Path $Raiz 'scripts\*\*.ps1') | ForEach-Object { . $_.FullName }
Get-ChildItem (Join-Path $Raiz 'menus\*.ps1') | ForEach-Object { . $_.FullName }
Write-Log 'Assistente iniciado'
Show-MenuPrincipal
Write-Log 'Assistente encerrado'
