function Test-WingetApp {
    param([string]$Id)

    $result = winget list --id $Id --exact 2>$null | Out-String
    return $result -match [regex]::Escape($Id)
}

function Test-LibreWolf {
    return Test-WingetApp "LibreWolf.LibreWolf"
}

function Test-Thunderbird {
    return Test-WingetApp "Mozilla.Thunderbird"
}

function Test-Mullvad {
    return Test-WingetApp "MullvadVPN.MullvadVPN"
}

function Test-Admin {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}