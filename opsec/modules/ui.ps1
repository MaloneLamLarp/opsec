function Center-Text {
    param(
        [string]$Text,
        [ConsoleColor]$ForegroundColor = "White"
    )

    $width = $Host.UI.RawUI.WindowSize.Width
    $padding = [Math]::Max(0, ($width - $Text.Length) / 2)

    Write-Host (" " * [int]$padding + $Text) -ForegroundColor $ForegroundColor
}

function Status-Mark {
    param([bool]$Status)

    if ($Status) {
        return "[OK]"
    } else {
        return "[NO]"
    }
}

function Show-Banner {
    Write-Host ""

    $banner = @(
"   ____  ____  ____  _____ ____ "
"  / __ \|  _ \/ ___|| ____/ ___|"
" | |  | | |_) \___ \|  _|| |    "
" | |__| |  __/ ___) | |__| |___ "
"  \____/|_|   |____/|_____\____|"
    )

    foreach ($line in $banner) {
        Center-Text $line -ForegroundColor Cyan
    }

    Center-Text "privacy setup utility" -ForegroundColor DarkGray
    Write-Host ""
}