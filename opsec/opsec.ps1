. "$PSScriptRoot\modules\ui.ps1"
. "$PSScriptRoot\modules\apps.ps1"
. "$PSScriptRoot\modules\status.ps1"
. "$PSScriptRoot\modules\privacy.ps1"
. "$PSScriptRoot\modules\firewall.ps1"
. "$PSScriptRoot\modules\network.ps1"
. "$PSScriptRoot\modules\proxy.ps1"

function Show-Menu {
    Clear-Host

    Show-Banner

    Write-Host ""
    Center-Text "[ STATUS ]"
    Write-Host ""

    Center-Text "$(Status-Mark (Test-Admin)) Running as Admin"
    Center-Text "$(Status-Mark (Test-LibreWolf)) LibreWolf"
    Center-Text "$(Status-Mark (Test-Thunderbird)) Thunderbird"
    Center-Text "$(Status-Mark (Test-Mullvad)) Mullvad VPN"
    Center-Text "$(Status-Mark (Test-Firewall)) Firewall"

    Write-Host ""
    Center-Text "[ ACTIONS ]"
    Write-Host ""

    Center-Text "[1] Install LibreWolf"
    Center-Text "[2] Install Thunderbird"
    Center-Text "[3] Install Mullvad VPN"
    Center-Text "[4] Enable Firewall"
    Center-Text "[5] Disable Advertising ID"
    Center-Text "[6] Randomize MAC Address"
    Center-Text "[7] Full OPSEC Setup"
    Center-Text "[8] Proxy Launcher"
    Center-Text "[0] Exit"

    Write-Host ""
}

do {
    Show-Menu

    $choice = Read-Host "opsec >"

    switch ($choice) {

        "1" { Install-LibreWolf }

        "2" { Install-Thunderbird }

        "3" { Install-Mullvad }

        "4" { Enable-Firewall }

        "5" { Disable-AdID }

        "6" { Set-RandomMac }

        "7" {
            Install-LibreWolf
            Install-Thunderbird
            Install-Mullvad
            Enable-Firewall
            Disable-AdID

            $macChoice = Read-Host "Randomize MAC too? (y/n)"
            if ($macChoice -eq "y") {
                Set-RandomMac
            }

            Write-Host ""
            Write-Host "Full setup complete." -ForegroundColor Green
        }

        "8" {
            Start-WithProxy
        }

        "0" {
            break
        }

        default {
            Write-Host ""
            Write-Host "Invalid choice." -ForegroundColor Red
        }
    }

    if ($choice -ne "0") {
        Pause
    }

} while ($true)