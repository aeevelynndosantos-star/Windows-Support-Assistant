function Show-MenuDispositivos {
    Show-Menu 'GERENCIAMENTO DE DISPOSITIVOS' @(
        (Item 'Dispositivos com problema' { Get-ComProblema })
        (Item 'Dispositivos USB' { Get-Usb })
        (Item 'Impressoras' { Get-Impressoras })
        (Item 'Lista de drivers' { Get-Drivers })
        (Item 'Abrir Gerenciador de Dispositivos' { Open-Gerenciador })
    )
}
