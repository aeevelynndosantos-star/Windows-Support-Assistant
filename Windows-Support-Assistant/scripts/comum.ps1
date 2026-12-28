function Write-Log([string]$Texto) {
    $linha = '{0}  {1}' -f (Get-Date -Format 'dd/MM/yyyy HH:mm:ss'), $Texto
    Add-Content -Path (Join-Path $Raiz 'logs\operacoes.log') -Value $linha -Encoding UTF8
}

function Item([string]$Nome, [scriptblock]$Acao, [switch]$SemPausa) {
    [pscustomobject]@{ Nome = $Nome; Acao = $Acao; SemPausa = [bool]$SemPausa }
}

# Desenha qualquer menu, trata erros e registra o que foi feito
function Show-Menu([string]$Titulo, [object[]]$Itens, [string]$Voltar = 'Voltar ao menu principal') {
    while ($true) {
        Clear-Host
        Write-Host ('=' * 52) -ForegroundColor Cyan
        Write-Host (' ' * [math]::Max(0, [int]((52 - $Titulo.Length) / 2)) + $Titulo) -ForegroundColor Yellow
        Write-Host ('=' * 52) -ForegroundColor Cyan
        for ($i = 0; $i -lt $Itens.Count; $i++) { Write-Host (" [{0}] {1}" -f ($i + 1), $Itens[$i].Nome) }
        Write-Host ('-' * 52) -ForegroundColor DarkGray
        Write-Host " [0] $Voltar"
        $op = (Read-Host "`n Selecione uma opção").Trim()
        if ($op -eq '0') { return }
        $n = 0
        if (-not [int]::TryParse($op, [ref]$n) -or $n -lt 1 -or $n -gt $Itens.Count) {
            Write-Host ' Opção inválida.' -ForegroundColor Red; Start-Sleep 1; continue
        }
        $item = $Itens[$n - 1]
        try {
            & $item.Acao | Out-Host
            Write-Log "OK: $Titulo > $($item.Nome)"
        } catch {
            Write-Host "`n Erro: $($_.Exception.Message)" -ForegroundColor Red
            Write-Log "ERRO: $Titulo > $($item.Nome): $($_.Exception.Message)"
            if ($item.SemPausa) { Read-Host ' Pressione Enter' | Out-Null }
        }
        if (-not $item.SemPausa) { Read-Host "`n Pressione Enter para voltar" | Out-Null }
    }
}

function Confirm-Acao([string]$Pergunta) { (Read-Host " $Pergunta (S/N)") -match '^[sS]' }

function Assert-Admin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $adm = [Security.Principal.WindowsBuiltInRole]::Administrator
    if (-not (New-Object Security.Principal.WindowsPrincipal $id).IsInRole($adm)) {
        throw 'Esta opção precisa do PowerShell aberto como Administrador.'
    }
}
