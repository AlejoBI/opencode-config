---
description: Audita y prepara un proyecto con tooling de calidad adecuado a su stack
agent: build
subagent: false
---

Aplica las skills `project-init`, `engineering-principles` y `project-quality-gates` al proyecto actual.

## Fase 1: auditoría sin cambios

Inspecciona el stack real, package manager, scripts, lockfiles, configuraciones de ESLint, Prettier, TypeScript, tests, build y CI. Lee `AGENTS.md`, `README.md` y la documentación de arquitectura/operación. No leas ni imprimas valores de secretos.

Devuelve un preview con:

```text
## Stack detectado
## Tooling existente
## Faltantes y conflictos
## Propuesta de configuración
### Archivos a crear o actualizar
### Dependencias a instalar
### Scripts a añadir
### Reglas SOLID/KISS/DRY/YAGNI aplicables
### Comandos de verificación
## Riesgos y decisiones pendientes
## Confirmación
```

## Fase 2: aplicación

No instales paquetes ni edites archivos hasta que el usuario confirme explícitamente el preview. Después aplica solo lo aprobado, conserva configuraciones válidas y ejecuta los quality gates disponibles.

No uses una configuración genérica si el proyecto ya tiene convenciones válidas. No añadas abstracciones, dependencias o reglas que no estén justificadas por el stack y el objetivo del proyecto.
