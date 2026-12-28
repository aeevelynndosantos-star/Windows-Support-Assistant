function Show-MenuConfiguracoes {
    Show-Menu 'CONFIGURAÇÕES' @(
        (Item 'Abrir pasta de relatórios' { Start-Process explorer.exe ('"{0}"' -f (Join-Path $Raiz 'reports')) })
        (Item 'Abrir pasta de logs' { Start-Process explorer.exe ('"{0}"' -f (Join-Path $Raiz 'logs')) })
        (Item 'Limpar histórico de operações' { if (Confirm-Acao 'Apagar o log?') { Clear-Content (Join-Path $Raiz 'logs\operacoes.log') } })
    )
}
