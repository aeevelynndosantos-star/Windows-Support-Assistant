function Get-TopMemoria { Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 15 | Format-Table Id, ProcessName, @{N='MB';E={[math]::Round($_.WorkingSet64/1MB)}} -AutoSize }
function Get-Servicos { Get-Service -ErrorAction SilentlyContinue | Sort-Object Status, DisplayName | Format-Table Status, Name, DisplayName -AutoSize }
function Stop-Processo {
    $n = 0
    if (-not [int]::TryParse((Read-Host ' ID do processo'), [ref]$n)) { throw 'ID inválido.' }
    $p = Get-Process -Id $n
    if (Confirm-Acao "Encerrar $($p.ProcessName)?") { Stop-Process -Id $n; 'Processo encerrado.' }
}
function Restart-Servico {
    Assert-Admin
    $s = Get-Service -Name (Read-Host ' Nome do serviço')
    if (Confirm-Acao "Reiniciar $($s.DisplayName)?") { Restart-Service -InputObject $s; 'Serviço reiniciado.' }
}
function Reset-Spooler { Assert-Admin; if (Confirm-Acao 'Reiniciar o spooler de impressão?') { Restart-Service Spooler; 'Spooler reiniciado.' } }
