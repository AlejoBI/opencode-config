---
name: Engineering Documentation
description: Diseña y mantiene requisitos, arquitectura, decisiones, planes, pruebas, releases y trazabilidad de proyectos de software
---

## Propósito

Aplicar un proceso de ingeniería de software completo sin generar documentación inútil. Cada documento debe tener un objetivo, un responsable, un estado y una fuente de verdad.

## Ciclo obligatorio

```text
Necesidad → requisitos → arquitectura → plan → desarrollo → pruebas → revisión → release → operación
```

## Reglas

1. No desarrollar requisitos ambiguos sin registrar supuestos y preguntas.
2. Separar alcance incluido, exclusiones y cambios posteriores.
3. Registrar decisiones importantes en ADRs, no solo en conversaciones.
4. Cada tarea debe tener resultado esperado y criterio de aceptación.
5. Mantener trazabilidad entre requisito, tarea, PR, prueba y entrega.
6. Registrar bloqueos, riesgos y decisiones pendientes en el seguimiento del proyecto.
7. No cerrar una tarea sin evidencia proporcional al riesgo.
8. Un cambio de alcance requiere análisis, aprobación y actualización contractual cuando corresponda.
9. Git conserva la documentación técnica versionada; el gestor de proyectos elegido conserva el estado operativo; Obsidian conserva conocimiento reutilizable.
10. No inventar fechas, aprobaciones, pagos, responsables ni evidencias.
11. Documentar el entorno y los recursos persistentes afectados para operaciones de datos, pruebas, migraciones y despliegues.
12. Registrar supuestos de reversibilidad, respaldo y rollback cuando un cambio pueda perder o transformar datos.

## Fuentes de verdad

| Información | Fuente |
|---|---|
| Estado, responsables y fechas | Gestor de proyectos del equipo |
| Código, PRs y documentación técnica del producto | GitHub |
| Conocimiento y patrones reutilizables | Obsidian |
| Contrato, aceptación y entrega | Documento aceptado y evidencia conservada |

## Definición de terminado

Una entrega está terminada cuando cumple requisitos, pasa los controles de calidad aplicables, tiene documentación suficiente, evidencia verificable y aceptación o decisión explícita sobre los pendientes.

Para cambios con impacto en datos o estado persistente, incluir evidencia de integridad y de rollback o recuperación proporcional al riesgo. Para UI, incluir estados, responsive y accesibilidad aplicables en los criterios de aceptación.

## Trazabilidad mínima

```text
REQ → issue/PR → prueba/evidencia → release/entrega
```
