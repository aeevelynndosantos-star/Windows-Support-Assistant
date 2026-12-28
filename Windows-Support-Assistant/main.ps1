& {
    $ErrorActionPreference = 'Stop'
    $url = 'https://github.com/aeevelynndosantos-star/Windows-Support-Assistant/archive/refs/heads/main.zip'
    $pasta = Join-Path $env:TEMP ('wsa_' + (Get-Random))
    New-Item -ItemType Directory $pasta | Out-Null
    Invoke-RestMethod $url -OutFile "$pasta\wsa.zip"
    Expand-Archive "$pasta\wsa.zip" $pasta
    $main = (Get-ChildItem $pasta -Recurse -Filter main.ps1 | Select-Object -First 1).FullName
    $raiz = Split-Path $main
    powershell -NoProfile -ExecutionPolicy Bypass -File $main
    $destino = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Relatorios-Suporte'
    if (Test-Path "$raiz\reports\*.txt") {
        New-Item -ItemType Directory -Force $destino | Out-Null
        Copy-Item "$raiz\reports\*.txt" $destino
    }
    Remove-Item $pasta -Recurse -Force
}
