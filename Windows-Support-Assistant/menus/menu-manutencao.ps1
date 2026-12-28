function Show-MenuManutencao {
    Show-Menu 'MANUTENÇÃO DO WINDOWS' @(
        (Item 'Limpar arquivos temporários' { Clear-Temporarios })
        (Item 'Reparar imagem do Windows (DISM)' { Repair-Imagem })
        (Item 'Verificar disco' { Test-Disco })
        (Item 'Abrir Windows Update' { Open-Atualizacoes })
        (Item 'Abrir Limpeza de Disco' { Open-LimpezaDisco })
    )
}
