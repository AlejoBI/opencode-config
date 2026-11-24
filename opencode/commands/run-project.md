---
description: Orquesta un proyecto por fases con agentes especializados y quality gates
agent: delivery-orchestrator
subagent: false
---

Coordina la solicitud indicada en `$ARGUMENTS` siguiendo la skill `agent-orchestration`.

Primero inspecciona el contexto y detecta el perfil y riesgo. Después presenta:

```text
Perfil detectado:
Riesgo:
Fases necesarias:
Agentes que participarán:
Artefactos de entrada:
Artefactos esperados:
Decisiones que requieren aprobación:
```

No modifiques archivos directamente. Delega la edición al agente adecuado y exige revisión y verificación antes de declarar la entrega terminada.
