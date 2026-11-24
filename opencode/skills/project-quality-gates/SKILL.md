---
name: Project Quality Gates
description: Revisa y verifica linter, formatter, tipos, tests, build, seguridad, accesibilidad y despliegue de un proyecto
---

## Uso

Activa esta skill para auditorías, revisiones, pull requests y antes de declarar una tarea terminada.

## Proceso

1. Lee `AGENTS.md`, `README.md`, documentación de arquitectura y los scripts del proyecto.
2. Detecta el stack real; no asumas que todos los repositorios usan las mismas herramientas.
3. Ejecuta primero las comprobaciones no destructivas disponibles.
4. Revisa los cambios contra la definición de terminado y los criterios de aceptación.
5. En frontend, usa Playwright si está configurado y revisa estados de carga, error, vacío, responsive y accesibilidad.
6. En backend o datos, revisa validación, autenticación, autorización, migraciones, idempotencia y secretos.
7. Nunca despliegues, publiques, hagas push, escribas en GitHub/ClickUp, apliques migraciones remotas ni borres datos sin preview y confirmación explícita para esa operación.
8. Los quality gates no autorizan operaciones externas: primero informa resultados, luego espera la autorización humana.

## Informe obligatorio

```text
Estado: PASS | PASS CON RIESGOS | FAIL
Comandos ejecutados:
Hallazgos por severidad:
Cobertura o limitaciones:
Archivos que requieren revisión humana:
```
