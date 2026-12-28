function Show-MenuProcessos {
    Show-Menu 'PROCESSOS E SERVIÇOS' @(
        (Item 'Processos que mais usam memória' { Get-TopMemoria })
        (Item 'Listar serviços' { Get-Servicos })
        (Item 'Encerrar processo' { Stop-Processo })
        (Item 'Reiniciar serviço' { Restart-Servico })
        (Item 'Reiniciar spooler de impressão' { Reset-Spooler })
    )
}
