function Start-WithProxy {
    $proxy = Read-Host "Proxy URL, example: socks5://127.0.0.1:9050"
    $app = Read-Host "App path, example: C:\Windows\System32\curl.exe"

    if (-not (Test-Path $app)) {
        Write-Host "App not found." -ForegroundColor Red
        return
    }

    $env:HTTP_PROXY = $proxy
    $env:HTTPS_PROXY = $proxy
    $env:ALL_PROXY = $proxy

    Start-Process $app

    Write-Host "Started with proxy env set: $proxy" -ForegroundColor Green
}