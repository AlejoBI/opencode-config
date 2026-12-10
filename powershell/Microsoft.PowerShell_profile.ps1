$opencodePath = "$env:USERPROFILE\.opencode\bin"
if ($opencodePath -notin $env:Path.Split(';')) {
    $env:Path = "$opencodePath;$env:Path"
}

[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding
Clear-Host
Write-Host "██╗  ██╗ █████╗ ██████╗ ██████╗ ██╗   ██╗██████╗  █████╗ ████████╗██╗  ██╗" -ForegroundColor Cyan
Write-Host "██║  ██║██╔══██╗██╔══██╗██╔══██╗╚██╗ ██╔╝██╔══██╗██╔══██╗╚══██╔══╝██║  ██║" -ForegroundColor Cyan
Write-Host "███████║███████║██████╔╝██████╔╝ ╚████╔╝ ██████╔╝███████║   ██║   ███████║" -ForegroundColor Cyan
Write-Host "██╔══██║██╔══██║██╔═══╝ ██╔═══╝   ╚██╔╝  ██╔═══╝ ██╔══██║   ██║   ██╔══██║" -ForegroundColor Cyan
Write-Host "██║  ██║██║  ██║██║     ██║        ██║   ██║     ██║  ██║   ██║   ██║  ██║" -ForegroundColor Cyan
Write-Host "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ╚═╝        ╚═╝   ╚═╝     ╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝" -ForegroundColor Cyan
Write-Host ""

Write-Host "  Bienvenido, $env:USERNAME!" -ForegroundColor Green
Write-Host "  $(Get-Date -Format 'dd/MM/yyyy HH:mm')" -ForegroundColor Yellow
Write-Host ""

Write-Host "OpenCode - Workflows disponibles:" -ForegroundColor Cyan
Write-Host "  /project-init       Revisar el stack y preparar tooling y calidad"
Write-Host "  /run-project        Coordinar el ciclo completo de trabajo"
Write-Host "  /engineering-docs   Revisar la documentacion de ingenieria"
Write-Host "  /verify             Ejecutar las comprobaciones del proyecto"
Write-Host "  /review             Revisar los cambios antes de entregar"
Write-Host ""

Write-Host "Ayuda de Warp: Ctrl+Shift+R busca workflows; Ctrl+P abre Command Palette"
Write-Host ""
Write-Host "Como empezar:" -ForegroundColor Cyan
Write-Host "  1. cd C:\ruta\del\proyecto"
Write-Host "  2. opencode"
Write-Host "  3. Escribe uno de los workflows listados arriba"
Write-Host ""
