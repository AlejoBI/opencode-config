# Inicializa nvm-windows para sesiones donde Windows no haya refrescado el entorno.
if (-not $env:NVM_HOME) {
    $env:NVM_HOME = [Environment]::GetEnvironmentVariable('NVM_HOME', 'User')
    if (-not $env:NVM_HOME) { $env:NVM_HOME = Join-Path $env:APPDATA 'nvm' }
}
if (-not $env:NVM_SYMLINK) {
    $env:NVM_SYMLINK = [Environment]::GetEnvironmentVariable('NVM_SYMLINK', 'User')
    if (-not $env:NVM_SYMLINK) { $env:NVM_SYMLINK = Join-Path $env:ProgramFiles 'nodejs' }
}
foreach ($nvmPath in @($env:NVM_SYMLINK, $env:NVM_HOME)) {
    if ((Test-Path $nvmPath) -and (($env:Path -split ';') -notcontains $nvmPath)) {
        $env:Path = "$nvmPath;$env:Path"
    }
}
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
Write-Host "nvm-windows - comandos rapidos (ejecuta uno a la vez):" -ForegroundColor Cyan
Write-Host "  nvm list                 Ver versiones instaladas y la activa"
Write-Host "  nvm install 22.14.0      Instalar una version que pida un proyecto"
Write-Host "  nvm use 22.14.0          Cambiar a esa version"
Write-Host "  nvm use 26.15.0          Volver a la version habitual"
Write-Host "  nvm uninstall 22.14.0    Quitar una version que ya no necesites"
Write-Host "  Flujo: nvm install VERSION; luego nvm use VERSION; confirma con node -v"
Write-Host "  Antes de desinstalar la version activa, cambia primero a otra version."
Write-Host ""
