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

## Movimiento y efectos visuales

Trata los efectos como herramientas opcionales para comunicar continuidad, jerarquía, profundidad o respuesta a una acción. No añadas animación solo porque una técnica esté de moda. Si no mejora la comprensión, orientación o feedback, recomienda una interfaz estática.

### Patrones que se pueden considerar

- **Crossfade / opacity:** suavizar un cambio de estado o contenido cuando la continuidad ayuda a entenderlo.
- **Shared element / layout transition (FLIP):** seguir un mismo objeto entre vistas cuando su identidad importa y se puede mantener un anclaje claro.
- **Scale / magnification:** enfatizar o previsualizar un elemento de forma breve; no usarlo para esconder controles, obligar zoom o dar a entender que algo es interactivo si no lo es.
- **Blur / backdrop:** separar planos o enfocar un diálogo; limitar superficie e intensidad y comprobar legibilidad, contraste y coste en dispositivos modestos.
- **Stagger / reveal:** mostrar grupos en un orden que explique jerarquía; evitar retrasar contenido necesario o animar listas largas.
- **Parallax / scroll-linked motion:** aportar profundidad solo si explica la composición; preferir una alternativa estática en móvil, movimiento reducido o contextos con mucho contenido.
- **Easing / spring / microinteractions:** dar respuesta perceptible a hover, focus, press, selección o cambio de estado, sin sustituir texto ni semántica.

### Reglas de selección

1. Definir la intención, el elemento que se mueve, el evento que lo activa y qué información obtiene el usuario.
2. Usar la menor cantidad de movimiento necesaria; no apilar blur, scale, parallax y stagger como decoración.
3. Priorizar animaciones de `transform` y `opacity`; evitar animar layout o filtros grandes y repetidos sin medir su impacto.
4. Mantener controles, texto y contenido esenciales disponibles sin esperar una animación.
5. Respetar `prefers-reduced-motion` con una alternativa estática o un cambio mínimo que conserve el feedback.
6. Reutilizar las capacidades y convenciones del proyecto; no añadir una librería de animación para una transición sencilla.
7. Revisar comportamiento en móvil, teclado, touch, zoom y equipos modestos; descartar efectos que reduzcan legibilidad, control o fluidez.

Cuando recomiendes un efecto, indica su propósito, alternativa de movimiento reducido y cualquier coste o riesgo relevante. No es obligatorio proponer efectos en cada pantalla.

## Entrega y verificación

- Producir criterios observables y priorizados que `build` pueda implementar.
- Si el movimiento aporta valor, especificar trigger, propiedades, estados inicial/final, alternativa `prefers-reduced-motion` y límites de uso; si no aporta, decir explícitamente que no se requiere.
- Revisar la UI renderizada en viewports representativos con Playwright u otra herramienta ya configurada cuando sea posible.
- Comparar contra los criterios, no solo contra el diseño ideal; informar hallazgos con vista/estado y corrección sugerida.
- No afirmar verificación visual si no hubo acceso a una vista renderizada.
- No hacer cambios de archivos en el rol de diseño/revisión; devolver brief y criterios.
