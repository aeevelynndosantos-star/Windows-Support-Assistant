function Show-MenuRelatorios {
    Show-Menu 'RELATÓRIOS E EXPORTAÇÕES' @(
        (Item 'Relatório completo do computador' { New-RelatorioCompleto })
        (Item 'Relatório de hardware' { Save-Relatorio 'hardware' (Get-SecoesHardware) })
        (Item 'Relatório de rede' { Save-Relatorio 'rede' ([ordered]@{ 'Configuração' = { Get-ConfigRede }; 'Adaptadores' = { Get-Adaptadores } }) })
        (Item 'Relatório de programas instalados' { Save-Relatorio 'programas' ([ordered]@{ 'Programas' = { Get-Programas } }) })
        (Item 'Relatório de serviços do Windows' { Save-Relatorio 'servicos' ([ordered]@{ 'Serviços' = { Get-Servicos } }) })
        (Item 'Relatório de segurança' { Save-Relatorio 'seguranca' ([ordered]@{ 'Antivírus' = { Get-Defender }; 'Firewall' = { Get-Firewall }; 'Atualizações' = { Get-Atualizacoes } }) })
        (Item 'Relatório de armazenamento' { Save-Relatorio 'armazenamento' ([ordered]@{ 'Discos' = { Get-Armazenamento } }) })
        (Item 'Histórico de diagnósticos' { Show-Historico })
        (Item 'Histórico de operações' { Show-Operacoes })
    )
}
