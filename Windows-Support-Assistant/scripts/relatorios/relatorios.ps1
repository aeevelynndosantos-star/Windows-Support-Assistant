function Save-Relatorio([string]$Nome, $Secoes) {
    Write-Host "`n Coletando informações..." -ForegroundColor Cyan
    $arquivo = Join-Path $Raiz ("reports\{0}_{1}.txt" -f $Nome, (Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'))
    $texto = @("RELATÓRIO: $($Nome.ToUpper())", "Gerado em $(Get-Date -Format 'dd/MM/yyyy HH:mm')")
    $falhas = 0
    foreach ($s in $Secoes.Keys) {
        Write-Host "  - $s"
        $texto += "`r`n===== $s ====="
        try { $texto += & $Secoes[$s] | Out-String -Width 160 }
        catch { $texto += "Não foi possível coletar: $($_.Exception.Message)"; $falhas++ }
    }
    $texto | Set-Content -Path $arquivo -Encoding UTF8
    Write-Host "`n Relatório gerado com sucesso!" -ForegroundColor Green
    if ($falhas) { Write-Host " Atenção: $falhas seção(ões) não puderam ser coletadas." -ForegroundColor Yellow }
    Write-Host " $arquivo"
    if (Confirm-Acao 'Deseja abrir o relatório?') { Start-Process notepad.exe "`"$arquivo`"" }
}
function Get-Programas {
    $chaves = 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
              'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
              'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
    Get-ItemProperty $chaves -ErrorAction SilentlyContinue | Where-Object DisplayName |
        Sort-Object DisplayName -Unique | Format-Table DisplayName, DisplayVersion, Publisher -AutoSize
}
function Get-SecoesHardware {
    [ordered]@{ 'Computador' = { Get-Computador }; 'Processador' = { Get-Processador }; 'Memória' = { Get-Memoria }
        'Placa-mãe e BIOS' = { Get-PlacaBios }; 'Vídeo' = { Get-Video }; 'Armazenamento' = { Get-Armazenamento } }
}
function New-RelatorioCompleto {
    $s = Get-SecoesHardware
    $s['Windows'] = { Get-Windows }; $s['Rede'] = { Get-ConfigRede }; $s['Programas'] = { Get-Programas }
    $s['Serviços'] = { Get-Servicos }; $s['Antivírus'] = { Get-Defender }; $s['Firewall'] = { Get-Firewall }
    Save-Relatorio 'completo' $s
}
function Show-Historico {
    $lista = Get-ChildItem (Join-Path $Raiz 'reports\diagnostico_*.txt') | Sort-Object LastWriteTime -Descending
    if ($lista) { $lista | Format-Table Name, LastWriteTime -AutoSize } else { 'Nenhum diagnóstico salvo ainda.' }
}
function Show-Operacoes { Get-Content (Join-Path $Raiz 'logs\operacoes.log') -Tail 30 -Encoding UTF8 }
