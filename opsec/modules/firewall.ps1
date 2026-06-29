function Enable-Firewall {
    Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled True
    Write-Host "Firewall enabled." -ForegroundColor Green
}

function Test-Firewall {
    $profiles = Get-NetFirewallProfile
    return ($profiles.Enabled -notcontains $false)
}