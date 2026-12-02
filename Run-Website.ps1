# Run Plant Care ASP.NET Website
$port = 5000
$siteDir = $PSScriptRoot

$iisExpress = "C:\Program Files\IIS Express\iisexpress.exe"
if (-not (Test-Path $iisExpress)) {
    $iisExpress = "C:\Program Files (x86)\IIS Express\iisexpress.exe"
}

if (-not (Test-Path $iisExpress)) {
    Write-Error "IIS Express not found. Please open Plant_care.sln in Visual Studio or install IIS Express."
    exit 1
}

Write-Host "========================================================" -ForegroundColor Green
Write-Host "       Starting Plant Care ASP.NET Website" -ForegroundColor Green
Write-Host "========================================================" -ForegroundColor Green
Write-Host "Directory: $siteDir"
Write-Host "URL:       http://localhost:$port/Default.aspx"
Write-Host "========================================================" -ForegroundColor Green

# Launch browser after a short pause
Start-Job -ScriptBlock {
    param($url)
    Start-Sleep -Seconds 2
    Start-Process $url
} -ArgumentList "http://localhost:$port/Default.aspx" | Out-Null

# Start IIS Express in foreground
& $iisExpress "/path:$siteDir" "/port:$port"
