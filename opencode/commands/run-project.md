---
description: Orquesta un proyecto por fases con agentes especializados y quality gates
agent: delivery-orchestrator
subagent: false
---

Coordina la solicitud indicada en `$ARGUMENTS` siguiendo la skill `agent-orchestration`.

Modo predeterminado: `autonomous-local`.

- Ejecuta de forma continua las fases locales permitidas.
- Delega edición, revisión y verificación a los agentes correspondientes.
- Reintenta correcciones locales cuando reviewer o verifier encuentren fallos,
  con un máximo de dos ciclos por fase.
- Se detiene ante decisiones ambiguas o cualquier operación externa.

Para detenerse entre fases, incluye `modo: guided` en la solicitud. Para dejar
claro el comportamiento autónomo, puedes incluir `modo: autonomous-local`.

Primero inspecciona el contexto y detecta el perfil y riesgo. Presenta un
resumen breve y comienza el ciclo local salvo que se haya solicitado el modo
`guided` o exista una puerta de aprobación:

```text
Perfil detectado:
Riesgo:
Fases necesarias:
Agentes que participarán:
Artefactos de entrada:
Artefactos esperados:
Decisiones que requieren aprobación:
```

No modifiques archivos directamente. Delega la edición al agente adecuado y
exige revisión y verificación antes de declarar la entrega terminada. No hagas
push, deploy, migraciones remotas, publicaciones ni escrituras en MCPs sin
preview y confirmación explícita.
