function New-RandomMac {

    $chars = "0123456789ABCDEF"
    $mac = "02"

    for ($i = 0; $i -lt 10; $i++) {
        $mac += $chars[(Get-Random -Minimum 0 -Maximum 16)]
    }

    return $mac
}

function Set-RandomMac {

    Clear-Host

    Write-Host "Available adapters:" -ForegroundColor Cyan
    Write-Host ""

    Get-NetAdapter | Format-Table Name, Status, MacAddress

    Write-Host ""

    $adapter = Read-Host "Adapter name"

    if (-not (Get-NetAdapter -Name $adapter -ErrorAction SilentlyContinue)) {
        Write-Host "Adapter not found." -ForegroundColor Red
        return
    }

    $newMac = New-RandomMac

    Write-Host ""
    Write-Host "Generated MAC: $newMac" -ForegroundColor Yellow

    $confirm = Read-Host "Apply? (y/n)"

    if ($confirm -ne "y") {
        return
    }

    try {

        Set-NetAdapterAdvancedProperty `
            -Name $adapter `
            -RegistryKeyword "NetworkAddress" `
            -RegistryValue $newMac `
            -NoRestart

        Disable-NetAdapter -Name $adapter -Confirm:$false
        Start-Sleep 2
        Enable-NetAdapter -Name $adapter -Confirm:$false

        Write-Host ""
        Write-Host "MAC changed successfully." -ForegroundColor Green

    }
    catch {

        Write-Host ""
        Write-Host "Adapter does not support MAC spoofing." -ForegroundColor Red
    }
}