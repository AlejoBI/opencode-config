---
name: Frontend Design
description: Diseña interfaces de producto distintivas, coherentes, accesibles y verificables en navegador
---

## Objetivo

Diseñar una UI que resuelva las tareas y contexto reales del producto, no una composición genérica. Mantener el lenguaje visual existente salvo que el encargo justifique cambiarlo.

## Antes de diseñar

1. Identificar usuarios, objetivo, contenido, acción primaria y restricciones.
2. Inspeccionar pantallas, componentes, tokens, tipografía, rutas y convenciones existentes.
3. Distinguir requisitos confirmados, supuestos y decisiones pendientes.
4. Definir los viewports y estados que se deben cubrir.

## Dirección visual

- Definir jerarquía, ritmo, alineación, densidad y énfasis antes de escoger adornos.
- Usar una dirección coherente de tipografía, color, superficies, iconografía e imágenes; explicar decisiones clave.
- Reutilizar tokens y componentes del proyecto antes de crear variantes o dependencias.
- Evitar layouts, gradientes, cards, sombras y hero sections intercambiables si no aportan al caso de uso.
- Priorizar contenido legible, acciones claras y estados comprensibles por encima de ornamentación.

## Comportamiento y accesibilidad

- Diseñar responsive para contenido y tareas reales; no limitarse a reducir la versión desktop.
- Definir estados de carga, error, vacío, éxito, permisos, foco/selección y validación.
- Asegurar navegación por teclado, foco visible, semántica HTML, nombres accesibles y contraste suficiente.
- Respetar `prefers-reduced-motion`; no comunicar estados solo con color o movimiento.
- Considerar contenido largo, zoom, idioma, entrada inválida y fallos de red cuando aplique.

## Entrega y verificación

- Producir criterios observables y priorizados que `build` pueda implementar.
- Revisar la UI renderizada en viewports representativos con Playwright u otra herramienta ya configurada cuando sea posible.
- Comparar contra los criterios, no solo contra el diseño ideal; informar hallazgos con vista/estado y corrección sugerida.
- No afirmar verificación visual si no hubo acceso a una vista renderizada.
- No hacer cambios de archivos en el rol de diseño/revisión; devolver brief y criterios.
