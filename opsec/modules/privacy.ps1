function Disable-AdID {
    New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" -Force | Out-Null

    Set-ItemProperty `
        -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" `
        -Name Enabled `
        -Value 0

    Write-Host "Advertising ID disabled." -ForegroundColor Green
}