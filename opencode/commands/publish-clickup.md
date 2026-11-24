---
description: Revisa ClickUp y prepara o publica una organización aprobada, siempre con preview antes de escribir
agent: clickup-organizer
subagent: true
---

Usa la información organizada de la conversación o de `$ARGUMENTS`.

Aplica la skill `clickup-organization`. Primero inspecciona el Workspace existente y genera un preview de cambios. No crees, actualices, muevas ni elimines nada hasta que el usuario escriba exactamente:

```text
confirmar cambios en ClickUp
```

Si el usuario ya confirmó en un mensaje posterior al preview, ejecuta únicamente los cambios incluidos en ese preview.
