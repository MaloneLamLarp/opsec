function Install-App {
    param([string]$Id)

    winget install --id $Id --exact --accept-package-agreements --accept-source-agreements
}

function Install-LibreWolf {
    Install-App "LibreWolf.LibreWolf"
}

function Install-Thunderbird {
    Install-App "Mozilla.Thunderbird"
}

function Install-Mullvad {
    Install-App "MullvadVPN.MullvadVPN"
}