function Show-MenuFerramentas {
    Show-Menu 'FERRAMENTAS DE SUPORTE TÉCNICO' @(
        (Item 'Gerenciador de Tarefas' { Open-Ferramenta 'taskmgr.exe' })
        (Item 'Visualizador de Eventos' { Open-Ferramenta 'eventvwr.msc' })
        (Item 'Gerenciamento de Disco' { Open-Ferramenta 'diskmgmt.msc' })
        (Item 'Assistência Rápida' { Open-Ferramenta 'ms-quick-assist:' })
        (Item 'Área de Trabalho Remota' { Open-Ferramenta 'mstsc.exe' })
    )
}
