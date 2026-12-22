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
5. Antes de tests, scripts o comandos con efectos laterales, inspecciona su configuración y aplica `engineering-safety`; usa recursos aislados.
6. En frontend, usa Playwright si está configurado y revisa propósito/jerarquía visual, estados de carga, error, vacío, éxito, responsive, teclado y accesibilidad. Comprueba el producto renderizado cuando sea posible, no solo el código.
7. En backend o datos, revisa validación, autenticación, autorización, límites de confianza, migraciones, idempotencia, integridad y secretos.
8. Contrasta pruebas con datos existentes: no resetear ni limpiar bases, volúmenes, archivos ignorados o datos de usuario por conveniencia.
9. Nunca despliegues, publiques, hagas push, escribas en GitHub u otro servicio externo, apliques migraciones remotas ni borres/sobrescribas datos sin preview y confirmación explícita para esa operación.
10. Los quality gates no autorizan operaciones externas: primero informa resultados, luego espera la autorización humana.

## Informe obligatorio

```text
Estado: PASS | PASS CON RIESGOS | FAIL
Comandos ejecutados:
Hallazgos por severidad:
Cobertura o limitaciones:
Archivos que requieren revisión humana:
Entorno y recursos persistentes afectados:
```
