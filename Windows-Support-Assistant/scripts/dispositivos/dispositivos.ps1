function Get-ComProblema {
    $d = Get-PnpDevice -PresentOnly | Where-Object Status -ne 'OK'
    if ($d) { $d | Format-Table Status, Class, FriendlyName -AutoSize } else { 'Nenhum dispositivo com problema.' }
}
function Get-Usb { Get-PnpDevice -Class USB -PresentOnly | Format-Table Status, FriendlyName -AutoSize }
function Get-Impressoras { Get-Printer | Format-Table Name, DriverName, PortName, PrinterStatus -AutoSize }
function Get-Drivers { Get-CimInstance Win32_PnPSignedDriver | Where-Object DeviceName | Sort-Object DeviceName | Format-Table DeviceName, DriverVersion -AutoSize }
function Open-Gerenciador { Start-Process devmgmt.msc }
