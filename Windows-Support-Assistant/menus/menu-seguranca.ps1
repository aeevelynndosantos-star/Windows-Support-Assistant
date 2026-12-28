function Show-MenuSeguranca {
    Show-Menu 'SEGURANÇA DO SISTEMA' @(
        (Item 'Status do Microsoft Defender' { Get-Defender })
        (Item 'Status do Firewall' { Get-Firewall })
        (Item 'Verificação rápida de vírus' { Start-VerificacaoRapida })
        (Item 'Listar administradores locais' { Get-Administradores })
        (Item 'Últimas atualizações instaladas' { Get-Atualizacoes })
    )
}
