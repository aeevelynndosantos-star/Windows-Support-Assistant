function Get-ConfigRede { ipconfig.exe /all }
function Test-Internet { Test-Connection 8.8.8.8 -Count 4 | Format-Table -AutoSize }
function Test-Dns { $s = Read-Host ' Site (ex.: microsoft.com)'; Resolve-DnsName $s | Format-Table -AutoSize }
function Get-Adaptadores { Get-NetAdapter | Format-Table Name, Status, LinkSpeed, MacAddress -AutoSize }
function Get-Portas { Get-NetTCPConnection -State Listen | Sort-Object LocalPort | Format-Table LocalAddress, LocalPort, OwningProcess -AutoSize }
function Clear-CacheDns { ipconfig.exe /flushdns }
