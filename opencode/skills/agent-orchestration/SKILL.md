---
name: Agent Orchestration
description: Coordina agentes especializados por fases con contexto, contratos, trazabilidad y quality gates
---

## Principio

Usar el agente mínimo necesario para cada fase y pasarle únicamente el contexto relevante, la salida de la fase anterior y las restricciones conocidas.

La orquestación tiene dos velocidades: autonomía continua para cambios locales
de bajo riesgo y pausas humanas para decisiones o efectos externos. No convertir
cada transición entre agentes en una pregunta si el alcance ya está aprobado.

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

## Bucle de ejecución local

En `autonomous-local`, el orquestador debe:

1. fijar objetivo, alcance y definición de terminado;
2. reunir el context pack mínimo;
3. seleccionar las fases según riesgo;
4. delegar la fase actual y conservar su contrato de salida;
5. pasar automáticamente la salida a la siguiente fase;
6. ejecutar reviewer y verifier antes de declarar terminado;
7. si hay fallos corregibles, volver a build con hallazgos concretos;
8. repetir como máximo dos ciclos de corrección por fase;
9. detenerse con evidencia cuando el fallo persista o aparezca una decisión humana.

En `guided`, se detiene después de cada fase y espera instrucciones.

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

También detenerse antes de instalar dependencias, leer secretos, ejecutar
operaciones remotas, escribir mediante MCP, crear commits no solicitados, hacer
push, publicar paquetes, migrar datos o desplegar. Un quality gate PASSED no
autoriza ninguna de esas acciones.
