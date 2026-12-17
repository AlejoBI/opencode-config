# Inventario de aplicaciones para reinstalar Windows

Inventario personal de aplicaciones instalado en el equipo al **17 de diciembre de 2026**. Está pensado como guía de recuperación; no incluye títulos de juegos. Revisa cuáles sigues usando antes de reinstalar: algunas aplicaciones pueden ser específicas de este computador.

## Desarrollo y trabajo

| Aplicación | Uso | Estado en este equipo | ID de WinGet / nota |
|---|---|---|---|
| Visual Studio Code | Editor principal para Vue, NestJS y TypeScript | Instalada | `Microsoft.VisualStudioCode` |
| IntelliJ IDEA | IDE alternativo | Instalada | `JetBrains.IntelliJIDEA` |
| Git | Control de versiones | Instalada | `Git.Git` |
| Node.js | Runtime activo para proyectos JavaScript/TypeScript | Activa mediante nvm-windows | Instalar con nvm; ver comandos abajo |
| nvm-windows | Administrar versiones de Node.js | Instalado | `CoreyButler.NVMforWindows` |
| Docker Desktop | Contenedores y servicios locales | Instalado | `Docker.DockerDesktop` |
| MongoDB Compass | Cliente gráfico para MongoDB | Instalada | `MongoDB.Compass.Full`; no incluye el servidor MongoDB |
| DBeaver Community | Cliente de bases de datos | Instalada | `DBeaver.DBeaver.Community` |
| Postman | Probar APIs | Instalada | Si WinGet no la reconoce al restaurar, instalar desde su sitio oficial |
| Bun | Runtime y gestor de paquetes JavaScript | Instalado | Reinstalar desde su fuente oficial si se necesita |
| Python | Python y herramientas auxiliares | Instalado | El equipo tiene Python Install Manager |
| JDK | Desarrollo Java | Instalado | Reinstalar solo si tus proyectos lo requieren |
| Java Runtime | Compatibilidad con aplicaciones/proyectos antiguos | Instalado | Confirmar necesidad antes de reinstalar |
| Windows Subsystem for Linux (WSL) | Entorno Linux en Windows | Instalado | `Microsoft.WSL` |

## Navegación, terminal y productividad

| Aplicación | Uso | Estado en este equipo | ID de WinGet / nota |
|---|---|---|---|
| Google Chrome | Navegador y pruebas web | Instalado | `Google.Chrome.EXE` |
| Warp | Terminal principal | Instalado | `Warp.Warp` |
| Microsoft 365 | Documentos de trabajo | Instalado | Licencia de empresa; confirmar acceso de Horizon al restaurar |
| Adobe Acrobat | Leer y trabajar con PDF | Instalado | Confirmar si se necesita la versión con licencia |
| Microsoft OneDrive | Sincronización de archivos | Instalado | Volver a iniciar sesión y revisar qué carpetas sincronizar |
| Obsidian | Notas | Instalado | `Obsidian.Obsidian`; respaldar el vault por separado |
| WinRAR | Archivos comprimidos | Instalado | `RARLab.WinRAR` |
| WizTree | Revisar uso del disco | Instalado | `AntibodySoftware.WizTree` |
| AnyDesk | Acceso remoto | Instalado | `AnyDesk.AnyDesk`; reinstalar solo si se utiliza |
| Windscribe | VPN | Instalada | `Windscribe.Windscribe`; requiere volver a iniciar sesión |
| Spotify | Música | Instalado | `Spotify.Spotify` |

## Herramientas para juegos y creación de contenido

Incluye clientes y utilidades, **no los juegos ni las bibliotecas de juegos**.

| Aplicación | Uso | Estado en este equipo | ID de WinGet / nota |
|---|---|---|---|
| Steam | Cliente y biblioteca de juegos | Instalado | `Valve.Steam` |
| Epic Games Launcher | Cliente y biblioteca de juegos | Instalado | `EpicGames.EpicGamesLauncher` |
| EA app | Cliente de juegos de EA | Instalada | `ElectronicArts.EADesktop` |
| OBS Studio | Grabación y transmisión | Instalado | `OBSProject.OBSStudio` |
| Discord | Voz y comunidad | Instalado | Instalar desde su sitio oficial si WinGet no lo detecta |

## Reinstalación rápida de herramientas de trabajo

Con WinGet disponible, se pueden reinstalar las aplicaciones listadas con ID usando estos comandos, uno por vez:

```powershell
winget install --exact --id Git.Git
winget install --exact --id Microsoft.VisualStudioCode
winget install --exact --id Docker.DockerDesktop
winget install --exact --id MongoDB.Compass.Full
winget install --exact --id DBeaver.DBeaver.Community
winget install --exact --id CoreyButler.NVMforWindows
```

Después de instalar nvm-windows, abre una terminal nueva y restaura Node:

```powershell
nvm install
nvm list
nvm use <version mostrada por nvm list>
node --version
```

Los comandos no restauran tus datos, proyectos, claves, licencias, extensiones del editor ni archivos de configuración personales. Respáldalos por separado. En particular, conserva los repositorios, el vault de Obsidian y cualquier archivo `.env` de forma privada; no publiques secretos en este repositorio.
