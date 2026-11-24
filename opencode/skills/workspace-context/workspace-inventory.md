# Inventario técnico del workspace

Este inventario resume los repositorios encontrados en `C:\Users\Gamer\Desktop\Repositories` durante la configuración inicial. Es contexto auxiliar; las instrucciones de cada proyecto mandan.

## Trabajo comercial y productos reutilizables

- `freelance`: base de conocimiento del negocio, servicios, precios, propuestas, contratos, entrega, soporte, productos web/SaaS y flujo Obsidian + GitHub. Es la fuente comercial vigente.
- `forge-kit-store`: monorepo de plantillas para PyMEs colombianas. React 19, TypeScript, Vite, Tailwind, shadcn/ui, Supabase, NestJS, Wompi, Vercel, Render, Docker, Vitest y Playwright.
- `ASHUA`: catálogo estático React + TypeScript + Vite en Cloudflare Pages, con documentación comercial y operativa completa.
- `jp-studio`: portafolio/demostración estática React + TypeScript + Vite, Cloudflare Pages, con calidad automatizada.
- `Portfolio`: portafolio personal React + TypeScript + Tailwind, internacionalización, SEO y optimización de imágenes/carga.

## Sistemas empresariales y técnicos

- `ERP-ENERSAVE`: ERP React 19/Vite/TypeScript/Tailwind/Supabase con RLS, Edge Functions, migraciones y reglas de seguridad estrictas en `AGENTS.md`. No desplegar ni aplicar migraciones sin autorización explícita.
- `IT-project-1`: ISOlytics, frontend React/TypeScript/Redux/Tailwind y siete microservicios Node/TypeScript detrás de Nginx, Firebase y Docker Compose.
- `Proyecto-IS2`: plataforma RAG React/Vite + FastAPI/Python, MongoDB, ChromaDB, Redis opcional y proveedores OpenAI/Gemini.
- `pruebas_tecnicas/pokemon_manager`: full-stack React/TypeScript + NestJS, JWT, PokéAPI, MySQL, Docker y GitHub Actions.
- `appMovilEjercicio`: Stride, Ionic React/Capacitor, Firebase RTDB/Auth, Dexie offline-first, Cloudinary, Leaflet, Vitest, Cypress, ESLint y Prettier.
- `desarrollo-mobile`: ejercicios Ionic/Capacitor y Android Studio; requiere validar build móvil y sincronización nativa.

## Académico, aprendizaje y datos

- `Proyecto-EDA2`: plataforma React/Vite de freelancers y empresas con Firebase, roles, trabajos y chat. Tiene ESLint/build, pero necesita formatter, tests, CI y auditoría visual/técnica.
- `random-things/bienestar-en-casa`: modelado de datos de servicios de bienestar a domicilio; MySQL/MariaDB, MongoDB, SQL, JSON Schema, Hackolade y guías de sustentación.
- `tech-interview-prep`: práctica de algoritmos y backend en Java; debe preservar el aprendizaje manual antes de usar IA.
- `pruebas_tecnicas`: agrupador de pruebas técnicas.

## Automatización y configuración

- `n8n-workflows`: n8n self-hosted con Docker Compose + PostgreSQL, workflows versionados y scripts PowerShell para Windows. Es la base para Gmail, ClickUp, Discord, GitHub y WhatsApp.
- `opencode-config`: configuración portable de OpenCode, agentes, skills, comandos, MCP y setup Windows.
- `AlejoBI`: perfil/README profesional, backend/full-stack, Java/Spring/WebFlux, Node, microservicios, Docker, Kubernetes, mensajería, observabilidad y bases SQL/NoSQL.

## Patrones que deben guiar futuros proyectos

1. Documentación por capas: negocio, arquitectura, operación, despliegue y decisiones.
2. Calidad verificable: formatter, linter, tipos, tests, build, E2E y `git diff --check` según el stack.
3. Un `AGENTS.md` local por proyecto cuando existan reglas, secretos, contratos o despliegues delicados.
4. No mezclar cambios de negocio, refactors, migraciones y limpieza en una sola tarea.
5. Todo cambio de datos compartidos requiere identificar consumidores y migración compatible.
6. Los proyectos comerciales necesitan criterios de aceptación, entrega, propiedad, soporte y operación; no solo código.
