function Show-MenuDiagnostico {
    Show-Menu 'DIAGNÓSTICO DO SISTEMA' @(
        (Item 'Informações gerais do computador' { Get-Computador })
        (Item 'Informações do hardware' { Get-Processador; Get-Video })
        (Item 'Informações do Windows' { Get-Windows })
        (Item 'Consultar memória RAM' { Get-Memoria })
        (Item 'Consultar armazenamento' { Get-Armazenamento })
        (Item 'Consultar placa-mãe e BIOS' { Get-PlacaBios })
        (Item 'Consultar tempo de atividade' { Get-TempoAtivo })
        (Item 'Verificar integridade do sistema' { Test-Integridade })
        (Item 'Executar diagnóstico completo' { Invoke-DiagnosticoCompleto })
    )
}
