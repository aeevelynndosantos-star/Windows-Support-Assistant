function Get-Computador { Get-CimInstance Win32_ComputerSystem | Format-List Name, Manufacturer, Model, UserName, Domain }
function Get-Processador { Get-CimInstance Win32_Processor | Format-List Name, NumberOfCores, NumberOfLogicalProcessors, MaxClockSpeed }
function Get-Video { Get-CimInstance Win32_VideoController | Format-List Name, DriverVersion }
function Get-Windows { Get-CimInstance Win32_OperatingSystem | Format-List Caption, Version, BuildNumber, OSArchitecture, InstallDate }
function Get-Memoria { Get-CimInstance Win32_PhysicalMemory | Format-Table DeviceLocator, Manufacturer, @{N='GB';E={[math]::Round($_.Capacity/1GB,1)}}, Speed -AutoSize }
function Get-Armazenamento {
    Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Format-Table DeviceID, VolumeName,
        @{N='Total GB';E={[math]::Round($_.Size/1GB,1)}}, @{N='Livre GB';E={[math]::Round($_.FreeSpace/1GB,1)}} -AutoSize
}
function Get-PlacaBios {
    Get-CimInstance Win32_BaseBoard | Format-List Manufacturer, Product, SerialNumber
    Get-CimInstance Win32_BIOS | Format-List Manufacturer, SMBIOSBIOSVersion, ReleaseDate
}
function Get-TempoAtivo {
    $t = (Get-Date) - (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
    "Ligado há $($t.Days) dia(s), $($t.Hours) hora(s) e $($t.Minutes) minuto(s)."
}
function Test-Integridade { Assert-Admin; sfc.exe /scannow }
function Invoke-DiagnosticoCompleto {
    Save-Relatorio 'diagnostico' ([ordered]@{
        'Computador' = { Get-Computador }; 'Windows' = { Get-Windows }; 'Processador' = { Get-Processador }
        'Memória' = { Get-Memoria }; 'Armazenamento' = { Get-Armazenamento }; 'Tempo ativo' = { Get-TempoAtivo } })
}
