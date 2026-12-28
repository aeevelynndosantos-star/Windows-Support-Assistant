function Show-MenuPrincipal {
    Show-Menu 'WINDOWS SUPPORT ASSISTANT' @(
        (Item 'Diagnóstico do Sistema' { Show-MenuDiagnostico } -SemPausa)
        (Item 'Gerenciamento de Rede' { Show-MenuRede } -SemPausa)
        (Item 'Manutenção do Windows' { Show-MenuManutencao } -SemPausa)
        (Item 'Segurança do Sistema' { Show-MenuSeguranca } -SemPausa)
        (Item 'Gerenciamento de Dispositivos' { Show-MenuDispositivos } -SemPausa)
        (Item 'Gerenciamento de Processos e Serviços' { Show-MenuProcessos } -SemPausa)
        (Item 'Relatórios e Exportações' { Show-MenuRelatorios } -SemPausa)
        (Item 'Ferramentas de Suporte Técnico' { Show-MenuFerramentas } -SemPausa)
        (Item 'Configurações' { Show-MenuConfiguracoes } -SemPausa)
    ) -Voltar 'Sair'
}
