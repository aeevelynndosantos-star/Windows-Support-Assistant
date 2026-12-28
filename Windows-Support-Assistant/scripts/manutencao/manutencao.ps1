function Clear-Temporarios {
    if (-not (Confirm-Acao 'Apagar arquivos temporários do seu usuário com mais de 2 dias?')) { return }
    $limite = (Get-Date).AddDays(-2)
    Get-ChildItem $env:TEMP -File -Recurse -ErrorAction SilentlyContinue |
        Where-Object LastWriteTime -lt $limite | Remove-Item -Force -ErrorAction SilentlyContinue
    'Limpeza concluída (arquivos em uso foram ignorados).'
}
function Repair-Imagem { Assert-Admin; if (Confirm-Acao 'Reparar a imagem do Windows? Pode demorar') { DISM.exe /Online /Cleanup-Image /RestoreHealth } }
function Test-Disco { Assert-Admin; chkdsk.exe $env:SystemDrive /scan }
function Open-Atualizacoes { Start-Process 'ms-settings:windowsupdate' }
function Open-LimpezaDisco { Start-Process cleanmgr.exe }
