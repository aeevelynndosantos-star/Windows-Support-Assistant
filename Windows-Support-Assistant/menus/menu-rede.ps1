function Show-MenuRede {
    Show-Menu 'GERENCIAMENTO DE REDE' @(
        (Item 'Configuração de rede' { Get-ConfigRede })
        (Item 'Testar conexão com a internet' { Test-Internet })
        (Item 'Testar DNS' { Test-Dns })
        (Item 'Adaptadores de rede' { Get-Adaptadores })
        (Item 'Portas em escuta' { Get-Portas })
        (Item 'Limpar cache DNS' { Clear-CacheDns })
    )
}
