function Get-Defender { Get-MpComputerStatus | Format-List AntivirusEnabled, RealTimeProtectionEnabled, AntivirusSignatureLastUpdated, QuickScanEndTime }
function Get-Firewall { Get-NetFirewallProfile | Format-Table Name, Enabled -AutoSize }
function Start-VerificacaoRapida { Write-Host ' Verificando, aguarde...'; Start-MpScan -ScanType QuickScan; 'Verificação concluída.' }
function Get-Administradores { Get-LocalGroupMember -SID 'S-1-5-32-544' | Format-Table Name, ObjectClass -AutoSize }
function Get-Atualizacoes { Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 15 | Format-Table HotFixID, Description, InstalledOn -AutoSize }
