---
name: Agent Orchestration
description: Coordina agentes especializados por fases con contexto, contratos, trazabilidad y quality gates
---

## Principio

Usar el agente mínimo necesario para cada fase y pasarle únicamente el contexto relevante, la salida de la fase anterior y las restricciones conocidas.

## Secuencia

```text
Contexto
→ Business Analyst
→ Solution Architect
→ Planner
→ Build
→ Reviewer
→ Verifier
→ Technical Writer
```

No todas las solicitudes requieren todas las fases. La selección depende del riesgo y del tipo de cambio.

## Selección por riesgo

### Bajo

Documentación menor, formatter, cambios simples y tareas sin impacto externo:

```text
Build → Verifier
```

### Medio

Nueva funcionalidad, API, integración, cambios de datos o UI relevante:

```text
Analyst → Planner → Build → Reviewer → Verifier
```

### Alto

Autenticación, permisos, pagos, datos personales, migraciones, producción o contratos:

```text
Analyst → Architect → Planner → Build → Reviewer → Verifier → Writer
```

## Context pack mínimo

Antes de delegar, reunir:

- `AGENTS.md`;
- `README.md`;
- perfil de proyecto;
- `project-review.md`;
- requisitos y criterios de aceptación;
- arquitectura y ADRs;
- scripts y dependencias;
- estado de Git y cambios actuales;
- restricciones del usuario.

## Contrato entre fases

Cada fase debe devolver:

- objetivo;
- hechos verificados;
- decisiones;
- supuestos;
- pendientes;
- artefactos producidos;
- riesgos;
- criterio de salida;
- evidencia disponible.

## Regla de parada

Detenerse y pedir decisión humana ante cambios de alcance, contratos, seguridad, datos de producción, costes, propiedad, despliegue o información contradictoria.
