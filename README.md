# OpenCode Config — Full Stack Engineering Setup

Configuración portable de OpenCode para trabajo de producto digital, ingeniería full stack y automatización con agentes. Incluye agentes especializados, skills reutilizables, comandos de calidad, MCPs esenciales, keybinds personalizados y scripts de instalación para Windows.

**Repo:** https://github.com/AlejoBI/opencode-config

---

## Índice

- [Instalación rápida](#instalaci%C3%B3n-r%C3%A1pida)
- [Prerrequisitos](#prerrequisitos)
- [Qué instala el setup](#qu%C3%A9-instala-el-setup)
- [Proveedores y modelos](#proveedores-y-modelos)
- [MCPs configurados](#mcps-configurados)
  - [Playwright MCP](#playwright-mcp)
  - [GitHub MCP](#github-mcp)
  - [Context7 MCP](#context7-mcp)
- [Claude Code (opt-in)](#claude-code-opt-in)
- [Custom commands](#custom-commands)
- [Keybinds](#keybinds)
- [Warp Workflows](#warp-workflows)
- [Inventario de aplicaciones](software-inventory.md)
- [Variables de entorno](#variables-de-entorno)
- [Seguridad y publicación](#seguridad-y-publicaci%C3%B3n)
- [Estructura del repositorio](#estructura-del-repositorio)
- [Cómo sincronizar entre máquinas](#c%C3%B3mo-sincronizar-entre-m%C3%A1quinas)
- [Verificación](#verificaci%C3%B3n)
- [Troubleshooting](#troubleshooting)

---

## Instalación rápida

### Windows

```powershell
# 1. Clonar el repo
git clone https://github.com/AlejoBI/opencode-config %USERPROFILE%\opencode-config

# 2. Ejecutar setup
%USERPROFILE%\opencode-config\setup.bat

# 3. CERRAR y ABRIR nueva terminal
# 4. Verificar
opencode mcp list
```

### macOS / Linux / WSL

```bash
# 1. Clonar el repo
git clone https://github.com/AlejoBI/opencode-config ~/opencode-config

# 2. Ejecutar setup
cd ~/opencode-config && bash setup.sh

# 3. Cargar los cambios
source ~/.bashrc

# 4. Verificar
opencode mcp list
```

**Nota:** Si no tienes Git instalado, ve a la sección [Prerrequisitos](#prerrequisitos).

---

## Prerrequisitos

### Necesario en cualquier máquina

| Requisito | Versión mínima | Para qué |
|-----------|---------------|----------|
| **Git** | 2.x | Clonar repos, GitHub MCP, custom commands de git |
| **Conexión a Internet** | — | Descargar MCPs, docs, APIs |

### Recomendado

| Software | Versión | Para qué |
|----------|---------|----------|
| **Chrome** o **Chromium** | Cualquiera | Chrome DevTools MCP (si no está, lo descarga automáticamente) |
| **Node.js** | 18+ | Se instala automáticamente en `~/.node/` (v22) |

### Opcional

| Software | Para qué |
|----------|----------|
| **Firefox** | Playwright E2E testing cross-browser |
| **Docker** | Si usas el MCP de Docker (no incluido en config por defecto) |

### Cómo instalar Git en cada OS

**Windows:**
```powershell
# Opción 1 — Git for Windows (recomendado)
# Descargar: https://git-scm.com/download/win

# Opción 2 — winget
winget install Git.Git

# Opción 3 — chocolatey
choco install git
```

**macOS:**
```bash
# Opción 1 — Xcode CLI Tools
xcode-select --install

# Opción 2 — Homebrew
brew install git
```

**Linux (Debian/Ubuntu):**
```bash
sudo apt update && sudo apt install git -y
```

**Linux (Arch):**
```bash
sudo pacman -S git
```

---

## Qué instala el setup

El script `setup.sh` (Unix) o `setup.bat` (Windows) hace automáticamente:

| Paso | Descripción |
|------|-------------|
| 1 | **OpenCode** — Si no está instalado, lo instala (curl o npm) |
| 2 | **PATH permanente** — Agrega `~/.opencode/bin` y `~/.node/` al PATH del sistema |
| 3 | **Node.js 22** — Descarga e instala en `~/.node/` (necesario para los MCP locales) |
| 4 | **Variables de entorno** — Crea `~/.env`, lo configura para que se cargue automáticamente, y pregunta por GITHUB_TOKEN |
| 5 | **Playwright Chromium** — Descarga el navegador Chromium para E2E testing |
| 6 | **Configs de OpenCode** — Copia `opencode.jsonc`, `tui.json`, comandos, agentes, skills e instrucciones a `~/.config/opencode/` |

El setup también sincroniza agentes y skills versionados desde `opencode/agents/` y `opencode/skills/`.

---

## Proveedores y modelos

Usa `/connect` para autenticar un proveedor y `/models` para seleccionar el modelo de la sesión. `opencode models` muestra el catálogo disponible para el servidor/configuración, pero que un modelo aparezca **no garantiza** que el plan conectado permita invocarlo ni que quede cuota. Confirma acceso y límites en la cuenta del proveedor; no ejecutes llamadas de prueba sin considerar consumo o facturación.

### OpenAI / ChatGPT

OpenCode admite conexión de OpenAI mediante inicio de sesión con ChatGPT/Codex o API key. Con inicio de sesión compatible, las solicitudes cuentan contra el uso del plan de ChatGPT/Codex; con API key se facturan aparte en la plataforma API. `/models` y `opencode models` no identifican por sí solos la modalidad de cobro ni el entitlement. Revisa la cuenta activa en `/connect` y el uso en **ChatGPT → Settings → Usage**.

Ejemplos que pueden aparecer en el catálogo actual (confirma disponibilidad en tu cuenta):

| Necesidad full-stack | Modelo configurado | Uso sugerido |
|---|---|---|
| Implementación habitual y cambios acotados | `openai/gpt-6-luna` | Modelo principal de bajo consumo relativo |
| Arquitectura, UI compleja y revisión exigente | `openai/gpt-6.3-astra` | Delegar solo cuando complejidad o riesgo lo justifiquen |
| Tarea intermedia | `openai/gpt-6.2-sol` | Alternativa de capacidad/coste intermedios si el plan la habilita |

Los IDs y modelos cambian con el catálogo y el acceso de cada cuenta. Las variantes `fast`/`flex` pueden tener reglas de uso distintas; no seleccionarlas automáticamente sin revisar su impacto en el allowance. La configuración asigna Astra a agentes especializados, pero OpenAI Plus tiene cuotas; que el modelo se liste no garantiza que la cuenta tenga acceso efectivo en ese momento.

### Otros proveedores

- **OpenRouter:** requiere su propia conexión y puede usar saldo/límites de OpenRouter. Un modelo con prefijo `openrouter/` no consume automáticamente el plan ChatGPT.
- **Google, DeepSeek y otros:** disponibilidad, privacidad y coste dependen de la conexión configurada y de sus términos actuales; confirmar en su consola antes de uso sensible.
- **Claude:** puede incorporarse luego mediante Claude Agent/login o una conexión API compatible. Su cuota y facturación son independientes de OpenAI.

### Optimizar delegación

- Mantener Luna para la mayoría de cambios de código y verificaciones rutinarias.
- Usar un agente con Astra para arquitectura/diseño y otro para revisión independiente en tareas complejas o de riesgo.
- Pasar a cada agente solo el objetivo, restricciones, archivos relevantes y criterios de salida; la delegación crea contexto y consume allowance adicional.
- No asumir que un agente o skill cambia automáticamente de modelo: comprobar o configurar el modelo del agente en OpenCode.

| Agente | Modelo | Responsabilidad |
|---|---|---|
| `build`, `plan`, `delivery-orchestrator`, `business-analyst`, `planner`, `verifier`, `technical-writer` | GPT-6 Luna | Trabajo habitual, planeación y verificación proporcional |
| `solution-architect`, `frontend-designer`, `reviewer`, `ui-auditor` | GPT-6.3 Astra | Arquitectura, diseño visual exigente y auditoría/revisión de riesgo bajo demanda |

El setup fija Luna como modelo principal y carga `instructions/agent-routing.md` para que `build` y `plan` deleguen según los disparadores descritos. `delivery-orchestrator` coordina el ciclo completo cuando se inicia `/run-project`; no es requisito para tareas pequeñas. El agente de diseño frontend es de solo lectura y entrega a build una dirección visual y criterios verificables. Si Astra no está disponible o se agota la cuota, OpenCode debe informar el error y pedir autorización antes de cambiar de modelo.

La skill `frontend-design` incluye patrones opcionales de movimiento —crossfade, shared element, scale/magnification, blur/backdrop, stagger, parallax y microinteractions— con propósito, alternativa `prefers-reduced-motion` y revisión de rendimiento. `web-design-guidelines` añade una checklist de auditoría Vercel versionada por commit; `ui-auditor` solo se delega en cambios visuales significativos y es de solo lectura. No se deben aplicar las reglas como checklist ciega ni combinar efectos por decoración.

## Graphify local para repositorios grandes

El repo incluye la skill de Graphify, pero no instala la CLI automáticamente. No distribuimos el plugin opcional de recordatorio porque modifica el primer comando de shell de una sesión. Si ya tienes la CLI instalada y en PATH, el primer índice de código usa análisis local sin llamadas al modelo:

```powershell
graphify extract . --code-only
graphify cluster-only . --no-label
```

Para actualizar un índice existente después de cambios de código, usa `graphify update .`; para consultas estructurales, prefiere `graphify query`, `def`, `callers`, `callees`, `chain`, `importers`, `tests` u `outline` antes de leer muchos archivos. Verifica siempre rutas y líneas importantes contra la rama actual. No se conecta Graphify Cloud ni su MCP. No procesa documentación, imágenes o PDFs, ni usa etiquetas generadas por modelo, salvo petición explícita. `graphify-out/` es caché local: no lo añadas a commits sin pedirlo.

### Instalación opcional y aislada de la CLI

Graphify CLI es una dependencia aparte (Python 3.11.5–3.14). Instálala solo si la necesitas; estos comandos la aíslan en un entorno virtual y fijan la versión:

Windows (PowerShell):

```powershell
$root = Join-Path $HOME '.config\opencode\tools\graphify'
New-Item -ItemType Directory -Force $root | Out-Null
py -3 -m venv (Join-Path $root 'venv')
& (Join-Path $root 'venv\Scripts\python.exe') -m pip install --disable-pip-version-check 'graphifyy==0.9.132'
```

macOS/Linux/WSL:

```bash
root="$HOME/.config/opencode/tools/graphify"
mkdir -p "$root"
python3 -m venv "$root/venv"
"$root/venv/bin/python" -m pip install --disable-pip-version-check 'graphifyy==0.9.132'
```

Después, añade temporalmente el directorio `venv/Scripts` (Windows) o `venv/bin` (Unix) al `PATH`, o configura un shim local hacia el ejecutable de Graphify. No ejecutes `graphify install --platform opencode`: el skill ya viene con este repo y ese instalador también añade el plugin de shell que aquí se decidió omitir.

## Claude Code (opt-in)

La carpeta `claude/` contiene una base portable y separada de OpenCode:

- `claude/settings.json.example`: permisos conservadores, denegaciones para rutas de secretos y confirmaciones para acciones externas.
- `claude/CLAUDE.md`: defaults generales de ingeniería y privacidad; no contiene políticas, nombres ni contexto interno de una organización.
- `claude/agents/ui-auditor.md`: auditor de código de interfaz en modo solo lectura, sin shell ni acceso de navegador.
- `claude/skills/web-design-guidelines/`: checklist fijada a un commit de Vercel y validada por SHA-256.

La instalación es manual y opt-in para no reemplazar `~/.claude/settings.json`, `~/.claude/CLAUDE.md`, plugins, proveedor/modelo, rutas de shell ni políticas de empresa que ya existan. Conserva los settings específicos de tu equipo en un overlay privado/local; no los copies a este repo si contienen nombres internos o controles confidenciales.

Windows (PowerShell):

```powershell
$claude = Join-Path $HOME '.claude'
New-Item -ItemType Directory -Force "$claude\agents", "$claude\skills\web-design-guidelines\references" | Out-Null
Copy-Item .\claude\agents\ui-auditor.md "$claude\agents\ui-auditor.md" -NoClobber
Copy-Item .\claude\skills\web-design-guidelines\SKILL.md "$claude\skills\web-design-guidelines\SKILL.md" -NoClobber
Copy-Item .\claude\skills\web-design-guidelines\references\command.md "$claude\skills\web-design-guidelines\references\command.md" -NoClobber
if (-not (Test-Path "$claude\settings.json")) { Copy-Item .\claude\settings.json.example "$claude\settings.json" -NoClobber }
```

Para usar el baseline de instrucciones, compáralo con tu `~/.claude/CLAUDE.md` y combínalo manualmente; no sobrescribas una guía existente. Para settings nuevos, copia `settings.json.example` a `~/.claude/settings.json` solo si todavía no existe. Si ya hay settings, integra las reglas de forma revisada y conserva claves locales; combina `ask` y `deny` en vez de reemplazarlos a ciegas. No versionamos el `settings.json` efectivo de ninguna máquina.

macOS/Linux/WSL: instala agente y skill bajo `~/.claude/agents/` y `~/.claude/skills/web-design-guidelines/`. `CLAUDE_CONFIG_DIR` puede cambiar la ubicación efectiva de Claude Code; confirma el directorio activo antes de copiar.

## MCPs configurados

### Visión general

| # | MCP | Tipo | Versión | Función |
|---|-----|------|---------|---------|
| 1 | **Playwright** | local | `@playwright/mcp@0.0.88` | E2E testing, screenshots y revisión visual; versión fijada |
| 2 | **GitHub** | local | `@modelcontextprotocol/server-github` | PRs, issues, code review y repos |
| 3 | **Context7** | remote | `https://mcp.context7.com/mcp` | Documentación técnica bajo demanda |

Chrome DevTools, Fetch y otros MCP se añaden cuando exista una necesidad concreta. Menos servidores reducen el contexto y los puntos de fallo.

### Configuración por MCP

#### Playwright MCP

**Qué hace:** E2E testing automatizado. Soporta Chromium, Firefox y WebKit (Safari). Usa el árbol de accesibilidad en vez de screenshots, lo que es más preciso y consume menos tokens.

**Instalación de browsers:**
```bash
# Instalar Chromium (ya lo hace setup.sh/bat)
npx playwright install chromium

# Para testing cross-browser (opcional):
npx playwright install firefox webkit
```

⚠️ **Nota:** WebKit (Safari) **no funciona en Windows**. En Windows solo Chromium + Firefox.

**Configuración:** Ninguna adicional. Se ejecuta con `npx -y @playwright/mcp@0.0.88`; la versión está fijada para evitar cambios silenciosos.

**Ejemplos de uso:**
```
/usando playwright, navega a mi-app.com y prueba el flujo de registro
/usando playwright, prueba el login en firefox
/usando playwright, busca un elemento con el texto "Enviar" y haz click
```

**Más info:** https://www.npmjs.com/package/@playwright/mcp

---

#### 3. GitHub MCP

**Qué hace:** Accede a la API de GitHub para crear PRs, revisar issues, gestionar repos, hacer code review, y automatizar flujos de trabajo.

**Requisito:** Necesita un **token de GitHub** con permisos.

**Cómo crear el token:**

1. Ve a https://github.com/settings/tokens
2. Haz click en **"Generate new token (classic)"**
3. Dale un nombre descriptivo (ej: "opencode-mcp")
4. Selecciona estos permisos mínimos:
   - `repo` (acceso a repositorios privados)
   - `read:org` (leer organizaciones)
   - `read:user` (leer datos de usuario)
5. Haz click en **"Generate token"**
6. **Copia el token** (se muestra una sola vez)

**Cómo configurarlo:**

El setup.sh/bat te preguntará por el token durante la instalación.

Si lo haces después de la instalación:

**En Unix/macOS/WSL:**
```bash
echo 'export GITHUB_TOKEN=ghp_TU_TOKEN_AQUI' >> ~/.env
source ~/.env
```

**En Windows (PowerShell como Administrador):**
```powershell
[System.Environment]::SetEnvironmentVariable('GITHUB_TOKEN','ghp_TU_TOKEN_AQUI','User')
```

**En Windows (cmd como Administrador):**
```cmd
reg add HKCU\Environment /v GITHUB_TOKEN /t REG_SZ /d "ghp_TU_TOKEN_AQUI" /f
```

> **Importante:** Después de configurar la variable de entorno, **cierra y abre una nueva terminal**.

**Verificar que funciona:**
```bash
opencode mcp list
# Deberías ver: github connected
```

**Ejemplos de uso:**
```
/usando github, crea un PR desde la rama actual con descripción detallada
/usando github, lista los issues abiertos del repo actual
/usando github, revisa el PR #12 y sugiere cambios
```

**Más info:** https://github.com/modelcontextprotocol/servers/tree/main/src/github

---

#### Context7 MCP

**Qué hace:** Busca documentación técnica actualizada de librerías, frameworks y herramientas al vuelo. No necesitas salir de OpenCode para buscar docs.

**Configuración:** Ninguna. Es un servidor remoto (no necesita instalación local).

**Ejemplos de uso:**
```
/usando context7, busca cómo migrar de React Router v5 a v6
/usando context7, busca la documentación de la API de Prisma para relaciones many-to-many
```

**Más info:** https://github.com/upstash/context7

---

## Custom commands

Los custom commands se usan escribiendo `/comando` dentro de OpenCode (TUI o Desktop).

Están definidos en `opencode/commands/*.md` y se copian automáticamente a `~/.config/opencode/commands/`.

### Lista completa

| Comando | Agente | Descripción |
|---------|--------|-------------|
| `/commit` | build | Analiza el diff y genera commit estructurado (Conventional Commits) |
| `/pr` | build | Crea Pull Request en GitHub con descripción detallada |
| `/review` | reviewer | Code review automático (solo lectura, no modifica) |
| `/test` | build | Corre tests con cobertura y sugiere fixes |
| `/deploy` | build | Build + test + deploy según el entorno |
| `/migrate` | build | Gestiona migraciones de base de datos |
| `/log` | build | Analiza logs y diagnostica errores |
| `/fix` | build | Debugging: analiza error y propone fix |
| `/docs` | build | Busca documentación técnica con Context7 MCP |
| `/clean` | build | Limpia cachés, contenedores y dependencias |
| `/diagram` | plan | Genera diagrama Mermaid de la arquitectura del proyecto |
| `/project-audit` | solution-architect | Auditoría de producto, arquitectura y calidad |
| `/verify` | verifier | Ejecuta gates de calidad sin modificar |
| `/proposal` | business-analyst | Convierte una necesidad en propuesta |
| `/project-docs` | planner | Revisa la documentación necesaria |
| `/organize` | technical-writer | Organiza información desordenada |
| `/engineering-docs` | technical-writer | Diseña o revisa la documentación completa de ingeniería |
| `/project-init` | build | Audita y prepara ESLint, Prettier, typecheck, tests y CI según el stack |
| `/run-project` | delivery-orchestrator | Coordina y verifica el ciclo completo; continúa automáticamente lo local |

### Detalle por comando

#### `/commit`
**Agent:** build | **Formato:** `/commit`

Analiza el diff actual (`git diff --staged` o `git diff`) y genera un mensaje de commit en formato Conventional Commits.

Tipo sugerido según el cambio:
- `feat:` — Nueva funcionalidad
- `fix:` — Corrección de bug
- `refactor:` — Refactorización sin cambios funcionales
- `chore:` — Tareas de mantenimiento
- `docs:` — Cambios en documentación
- `test:` — Añadir o modificar tests
- `style:` — Cambios de formato (lint, prettier)
- `perf:` — Mejora de rendimiento
- `ci:` — Cambios en CI/CD
- `build:` — Cambios en el sistema de build

```
Ejemplo de output:
feat(api): añadir endpoint de autenticación con JWT

- Implementado login con email y contraseña
- Generación de tokens JWT con refresh
- Middleware de verificación de token
- Tests de integración para el flujo completo
```

#### `/pr`
**Agent:** build | **Formato:** `/pr` (desde una rama de feature)

Crea un Pull Request en GitHub usando el GitHub MCP. Incluye:
- Resumen de cambios
- Motivación y contexto
- Lista de cambios principales
- Cómo se probó
- Checklist de code review

#### `/review`
**Agent:** reviewer (read-only) | **Formato:** `/review` o `/review src/archivo.ts`

Hace code review del proyecto completo o de archivos específicos. Evalúa:
- **Arquitectura** — diseño, acoplamiento
- **Performance** — cuellos de botella, N+1 queries
- **Seguridad** — inyecciones, validación de inputs
- **Mantenibilidad** — claridad, tests, duplicación
- **Buenas prácticas** — estándares del lenguaje
- **Errores** — bugs, manejo de errores

Clasifica los hallazgos por criticidad: 🔴 Alto / 🟡 Medio / 🟢 Bajo

#### `/test`
**Agent:** build | **Formato:** `/test`

Detecta el framework de tests (Vitest, Jest, Mocha, PyTest, etc.), ejecuta los tests con cobertura, reporta resultados y sugiere fixes para fallos.

#### `/deploy`
**Agent:** build | **Formato:** `/deploy dev` o `/deploy prod`

Prepara y ejecuta el pipeline de deploy únicamente después de una aprobación
explícita para el entorno concreto:
1. Detecta el stack (package.json, Dockerfile, vercel.json, etc.)
2. Corre build
3. Ejecuta tests
4. Muestra el preview del comando, entorno, cambios y riesgos
5. Pide confirmación incluso para dev/staging
6. Despliega y reporta URL solo después de la confirmación

#### `/migrate`
**Agent:** build | **Formato:** `/migrate create <nombre>`, `/migrate run`, `/migrate rollback`, `/migrate status`

Detecta el ORM/configuración (Prisma, TypeORM, Drizzle, Knex, Alembic, etc.) y usa los comandos apropiados.

Las migraciones remotas siempre requieren preview y confirmación separada.

#### `/run-project`
**Agent:** delivery-orchestrator | **Formato:** `/run-project "objetivo"`

Coordina el ciclo completo usando el modo `autonomous-local` por defecto:

```text
contexto → requisitos → arquitectura/plan → build → review → verify → documentación
```

Continúa automáticamente entre fases cuando el trabajo permanece dentro del
repositorio local. Si reviewer o verifier encuentran un fallo corregible,
delegan la corrección y repiten el ciclo hasta dos veces por fase.

Usa `modo: guided` para detenerse después de cada fase. En ambos modos exige
aprobación antes de instalar dependencias, leer secretos, usar Firebase real,
escribir en GitHub u otros servicios externos, crear commits no solicitados, hacer push, publicar,
migrar o desplegar.

#### `/log`
**Agent:** build | **Formato:** `/log` o `/log "error de conexión"`

Busca logs recientes, analiza patrones de error, stack traces, y propone causas raíz con posibles fixes.

#### `/fix`
**Agent:** build | **Formato:** `/fix "TypeError: Cannot read property"` o `/fix` (detecta error automáticamente)

Analiza un error, investiga la causa raíz, propone fix con código. Pide autorización antes de modificar.

#### `/docs`
**Agent:** build | **Formato:** `/docs "useReducer en React"`

Busca documentación técnica usando Context7 MCP y Fetch MCP. Devuelve resumen, fragmentos clave y enlaces.

#### `/clean`
**Agent:** build | **Formato:** `/clean`

Limpia: cachés de node_modules/.next/.cache, npm/pnpm cache, contenedores Docker no usados, imágenes dangling, archivos .log/.tmp.

#### `/diagram`
**Agent:** plan (read-only) | **Formato:** `/diagram`

Analiza la estructura del proyecto y genera un diagrama en formato Mermaid (componentes, relaciones, flujo de datos). Devuelve el código Mermaid listo para copiar a un `.md`.

---

## Keybinds

Atajos de teclado configurados en `opencode/tui.json`.

### Tecla líder

La tecla `Ctrl+X` es la **tecla líder**. Muchos atajos requieren presionarla primero y luego otra tecla.

```
Ctrl+X → n   = Nueva sesión
Ctrl+X → l   = Listar sesiones
Ctrl+X → u   = Undo
Ctrl+X → r   = Redo
```

### Atajos principales

| Atajo | Acción |
|-------|--------|
| `Ctrl+X` → `n` | Nueva sesión |
| `Ctrl+X` → `l` | Listar sesiones |
| `Ctrl+X` → `u` | Undo (deshacer cambios) |
| `Ctrl+X` → `r` | Redo |
| `Ctrl+X` → `c` | Compactar contexto |
| `Ctrl+X` → `y` | Copiar mensaje |
| `Ctrl+X` → `e` | Abrir archivo en editor externo |
| `Ctrl+X` → `s` | Ver estado de la sesión |
| `Ctrl+X` → `b` | Mostrar/ocultar sidebar |
| `Ctrl+X` → `t` | Cambiar tema |
| `Ctrl+X` → `↓` | Ir al primer hijo (subagente) |
| `Tab` | Cambiar al siguiente agente |
| `Shift+Tab` | Cambiar al agente anterior |
| `Ctrl+P` | Lista de comandos (`/`) |
| `Ctrl+A` | Cambiar proveedor / modelo |
| `Ctrl+T` | Cambiar variante (effort del modelo) |
| `F2` | Ciclar al siguiente modelo reciente |
| `Shift+F2` | Ciclar al modelo reciente anterior |
| `Ctrl+R` | Renombrar sesión |
| `Esc` | Interrumpir al agente |
| `Ctrl+Alt+K` | **Which-key:** muestra todos los atajos disponibles |

### Atajos en el input (modo Readline/Emacs)

| Atajo | Acción |
|-------|--------|
| `Ctrl+A` / `Ctrl+E` | Ir al inicio / final de línea |
| `Ctrl+←` / `Ctrl+→` | Saltar palabra anterior / siguiente |
| `Ctrl+K` | Borrar hasta el final de línea |
| `Ctrl+U` | Borrar toda la línea |
| `Ctrl+W` | Borrar palabra anterior |
| `Ctrl+D` | Borrar carácter bajo el cursor |
| `Shift+Enter` | Nueva línea (input multilínea) |
| `Ctrl+Z` | Undo en el input (también `Ctrl+-`) |

### Cómo personalizar

Edita `opencode/tui.json` y haz commit:

```jsonc
{
  "keybinds": {
    "session_compact": "<leader>c",     // Cambiar atajo
    "session_compact": "none"           // Deshabilitar atajo
  }
}
```

---

## Variables de entorno

### Configuración automática

El setup crea `~/.env` y lo configura para que se cargue automáticamente en cada terminal (bash/zsh).

Contenido de `~/.env`:

```bash
# GitHub Personal Access Token (necesario para GitHub MCP)
# Crear en: https://github.com/settings/tokens
# Permisos: repo, read:org, read:user
GITHUB_TOKEN=ghp_TU_TOKEN_AQUI

# (Opcional) URL de base de datos para futuros MCPs de DB
DATABASE_URL=postgresql://usuario:password@localhost:5432/mi_db
```

### Variables requeridas

| Variable | Requerido | Para qué |
|----------|-----------|----------|
| `GITHUB_TOKEN` | Sí (para GitHub MCP) | Acceso a API de GitHub |

### Variables opcionales

| Variable | Para qué |
|----------|----------|
| `DATABASE_URL` | Conexión a base de datos (para futuros MCPs) |
| `OPENCODE_CONFIG` | Ruta personalizada al archivo de configuración |
| `OPENCODE_DISABLE_AUTOUPDATE` | `true` para deshabilitar auto-actualizaciones |

### Cómo cargar las variables manualmente

```bash
# En bash/zsh
source ~/.env

# Verificar solo presencia; no imprimir el valor
if [ -n "$GITHUB_TOKEN" ]; then echo "GITHUB_TOKEN configurado"; else echo "GITHUB_TOKEN no configurado"; fi
```

---

## Estructura del repositorio

```
opencode-config/
├── setup.sh                    # Setup para Unix/macOS/Linux/WSL
├── setup.bat                   # Setup para Windows
├── .gitignore
├── .env.example                # Template de variables de entorno
├── README.md                   # Este archivo
├── templates/                  # Plantillas de proyectos y documentación de ingeniería
│   ├── project-context.md
│   ├── project-profiles/        # Perfiles por tipo de proyecto
│   ├── requirements.md
│   ├── architecture.md
│   ├── adr.md
│   ├── technical-plan.md
│   ├── development-task.md
│   ├── test-plan.md
│   ├── release-checklist.md
│   ├── change-request.md
│   └── project-status.md
├── warp/
│   └── workflows/              # Accesos rápidos de Warp para abrir OpenCode
├── claude/
│   ├── settings.json.example   # Baseline de permisos, no settings efectivos de una máquina
│   ├── CLAUDE.md               # Defaults portables de ingeniería y privacidad
│   ├── agents/ui-auditor.md    # Auditor de interfaz read-only
│   └── skills/                 # Skills reutilizables de Claude Code
└── opencode/
    ├── opencode.jsonc          # Config global de OpenCode + MCPs
    ├── tui.json                # Keybinds personalizados
    └── commands/               # Custom commands (/comando)
        ├── commit.md
        ├── pr.md
        ├── review.md
        ├── test.md
        ├── deploy.md
        ├── migrate.md
        ├── log.md
        ├── fix.md
        ├── docs.md
        ├── clean.md
        ├── diagram.md
        ├── engineering-docs.md
        ├── project-init.md
        └── run-project.md
    ├── agents/                  # Agentes especializados
    └── skills/                  # Skills reutilizables
```

---

## Warp Workflows

Los workflows se copian a la carpeta local de Warp en Windows:

```text
%APPDATA%\warp\Warp\data\workflows\
```

En Warp se buscan con `Ctrl+Shift+R` o desde `Ctrl+P`. Cada workflow abre OpenCode en la ruta indicada y muestra el comando que debes escribir dentro de OpenCode.

Workflows incluidos:

- `OpenCode - Abrir proyecto`
- `OpenCode - Iniciar proyecto`
- `OpenCode - Ejecutar proyecto`
- `OpenCode - Documentación de ingeniería`
- `OpenCode - Verificar calidad`
- `OpenCode - Ayuda rápida`

---

## Perfil de PowerShell (Windows)

El perfil versionado en `powershell/Microsoft.PowerShell_profile.ps1` muestra
la bienvenida, los workflows disponibles, los pasos para iniciar OpenCode y
una ayuda de comandos para nvm-windows. Inicializa las rutas de nvm en cada
sesión y muestra comandos para listar, instalar, cambiar y quitar versiones.
El instalador `setup.bat` lo copia a los perfiles de Windows PowerShell y
PowerShell 7:

```text
%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1
%USERPROFILE%\Documents\PowerShell\Microsoft.PowerShell_profile.ps1
```

Después de ejecutar el instalador, abre una nueva ventana de PowerShell para
ver el perfil. Para restaurarlo manualmente desde la raíz del repositorio:

```powershell
Copy-Item .\powershell\Microsoft.PowerShell_profile.ps1 $PROFILE -Force
```

Al reinstalar en otro ordenador, vuelve a ejecutar `setup.bat` para copiar la
versión actual del repositorio.

---

## Seguridad y publicación

El comportamiento predeterminado es **local por defecto**. Los agentes pueden
leer, analizar, editar, probar y construir localmente, pero no deben publicar
resultados automáticamente.

Antes de cualquier operación externa deben:

1. ejecutar los quality gates disponibles;
2. mostrar un preview con el comando exacto, entorno, cambios y riesgos;
3. esperar confirmación explícita para esa operación concreta;
4. ejecutar únicamente lo aprobado y reportar la evidencia.

Esto aplica a `git push`, PRs y releases de GitHub, publicación de paquetes,
`docker push`, despliegues en Vercel/Railway/Supabase/Fly.io, migraciones
remotas y escrituras en servicios externos. Dev/staging también son entornos externos y
requieren confirmación; producción requiere una confirmación separada.

La configuración de `opencode.jsonc` solicita aprobación para esos comandos y
para las herramientas de GitHub. Las instrucciones de seguridad no
sustituyen la revisión humana: pasar los tests nunca equivale a autorizar un
push o un deploy.

---

## Cómo sincronizar entre máquinas

### En la máquina actual (ya está)

El repo ya está subido a GitHub en `main`. Cualquier cambio que hagas:

```bash
cd ~/opencode-config  # o C:\Users\Gamer\Desktop\Repositories\opencode-config
git add .
git commit -m "feat: añadir nuevo MCP de Docker"
git push
```

### En una máquina nueva

```bash
# Windows
git clone https://github.com/AlejoBI/opencode-config %USERPROFILE%\opencode-config
%USERPROFILE%\opencode-config\setup.bat

# macOS / Linux / WSL
git clone https://github.com/AlejoBI/opencode-config ~/opencode-config
cd ~/opencode-config && bash setup.sh
```

### Para mantener actualizado

```bash
cd ~/opencode-config
git pull
bash setup.sh   # o .\setup.bat
```

El setup es **idempotente**: puedes ejecutarlo cuantas veces quieras sin romper nada.

---

## Verificación

Después de la instalación, verifica que todo funciona:

```bash
# 1. Listar MCPs
opencode mcp list
# Deberías ver: playwright ✓, github ✓ y context7 ✓.

# 2. Ver proveedores conectados
opencode auth list
# Deberías ver los proveedores autenticados que tengas configurados.

# 3. Ver modelos disponibles
opencode models
# Selecciona el modelo GPT compartido desde /models.

# 4. Ver versión de Node.js
node --version
# Debería mostrar: v22.x

# 5. Ver versión de OpenCode
opencode --version

# 6. Probar un custom command (dentro de OpenCode)
# /test

# 7. Probar un MCP (dentro de OpenCode)
# "usando playwright, abre https://ejemplo.com y dime el título"
```

### Quick check de salud

```bash
opencode mcp list
echo "Node: $(node --version)"
echo "OpenCode: $(opencode --version)"
echo "GitHub Token: $(if [ -n "$GITHUB_TOKEN" ]; then echo '✓ configurado'; else echo '✗ no configurado'; fi)"
```

---

## Troubleshooting

### `opencode mcp list` muestra `failed` para un MCP

**Causa posible:** Node.js versión incorrecta o MCP no instalado.

**Solución:**
```bash
# Verificar Node.js
node --version   # Debe ser 18+
export PATH="$HOME/.node:$PATH"

# Reiniciar MCP (desde OpenCode: /reconnect o reiniciar OpenCode)
```

### `github` MCP muestra `failed` o `disconnected`

**Causa probable:** `GITHUB_TOKEN` no configurado.

**Solución:**
```bash
# Verificar si está configurado
# Verifica solo presencia; no imprimir el valor del token
if [ -n "$GITHUB_TOKEN" ]; then echo "GITHUB_TOKEN configurado"; else echo "GITHUB_TOKEN no configurado"; fi

# Si no, configurarlo
echo 'export GITHUB_TOKEN=ghp_TU_TOKEN_AQUI' >> ~/.env
source ~/.env
```

### `opencode` no se encuentra después de instalar

**Causa:** El PATH no se actualizó en la terminal actual.

**Solución:**
```bash
# Cargar el PATH actualizado
source ~/.bashrc

# O abrir una terminal nueva completamente
```

### En Windows, `opencode` no funciona en PowerShell/cmd

**Causa:** El PATH del sistema no se actualizó.

**Solución:**
```powershell
# Opción 1 — Cerrar y abrir nueva terminal
# Opción 2 — Actualizar PATH manualmente
$env:PATH = "$env:USERPROFILE\.opencode\bin;$env:PATH"
```

### El setup dice que no encuentra Git

**Solución:** Instalar Git (ver [Prerrequisitos](#prerrequisitos)) y volver a ejecutar el setup.

### Error `Unexpected token import` con un MCP local

**Causa:** Node.js versión 8 (la que viene con algunos sistemas).

**Solución:** El instala Node.js 22 en `~/.node/`, pero necesitas que esté en el PATH del sistema. Ejecuta el setup de nuevo o verifica manualmente:
```bash
export PATH="$HOME/.node:$PATH"
node --version   # Debe ser v22.x
```

---

## Personalización

### Agregar un nuevo MCP

1. Edita `opencode/opencode.jsonc`
2. Añade la configuración del MCP bajo `mcp.servers` usando la sintaxis V2
3. Haz commit y push
4. En las otras máquinas: `git pull && bash setup.sh`

### Agregar un custom command

1. Crea un archivo `.md` en `opencode/commands/`
2. El nombre del archivo será el nombre del comando (`/nombre`)
3. Haz commit y push

### Cambiar keybinds

1. Edita `opencode/tui.json`
2. Haz commit y push

### Agregar un agente o skill

- Agentes reutilizables: `opencode/agents/<nombre>.md`
- Skills reutilizables: `opencode/skills/<nombre>/SKILL.md`
- El setup los copia a la configuración global de OpenCode.

### Personalización local (solo esta máquina)

Para cambios que no quieras sincronizar, edita directamente:
- `~/.config/opencode/opencode.jsonc`
- `~/.config/opencode/tui.json`
- `~/.config/opencode/commands/` (agrega comandos aquí)

---

## License

MIT — Alejandro Bravo Isajar
