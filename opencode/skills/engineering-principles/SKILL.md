---
name: Engineering Principles
description: Aplica SOLID, KISS, DRY, YAGNI, seguridad, accesibilidad y diseño mantenible sin sobreingeniería
---

## Propósito

Diseñar y construir software mantenible, verificable y proporcional al problema. Los principios son criterios de decisión, no excusas para introducir patrones innecesarios.

## Principios obligatorios

### SOLID

- **S — Single Responsibility:** cada módulo debe tener una razón clara para cambiar.
- **O — Open/Closed:** extender comportamiento sin modificar continuamente código estable.
- **L — Liskov Substitution:** las implementaciones deben respetar el contrato de sus abstracciones.
- **I — Interface Segregation:** interfaces pequeñas y específicas, no contratos gigantes.
- **D — Dependency Inversion:** el dominio no debe depender de detalles de infraestructura.

### KISS

Elegir la solución más simple que cumpla los requisitos, calidad, seguridad y operación esperadas.

### DRY

No duplicar conocimiento que deba cambiar junto. La duplicación accidental se corrige; la duplicación deliberada puede ser mejor que una abstracción prematura.

### YAGNI

No implementar funcionalidades, capas, configuraciones o escalabilidad que no estén justificadas por una necesidad actual o un riesgo demostrado.

### Otros criterios

- Cohesión alta y acoplamiento bajo.
- Composición antes que herencia cuando simplifique el diseño.
- Validación en los límites del sistema.
- Errores explícitos y observables.
- Seguridad y privacidad desde el diseño.
- Accesibilidad desde el primer flujo de usuario.
- Dependencias mínimas, mantenidas y justificadas.
- Cambios pequeños, reversibles y fáciles de revisar.

## Reglas de implementación

1. Entender el requisito antes de crear abstracciones.
2. Mantener separadas presentación, dominio, datos e infraestructura cuando la complejidad lo justifique.
3. No crear una capa solo para cumplir un patrón.
4. No ocultar errores con `any`, `try/catch` vacío, silencios o casts sin explicación.
5. No mezclar refactorizaciones amplias con cambios funcionales sin necesidad.
6. Preferir nombres claros a comentarios que expliquen código confuso.
7. Mantener funciones y componentes pequeños cuando eso mejore la comprensión, no por una métrica arbitraria.
8. Probar comportamiento y contratos, no detalles internos innecesarios.

## Preguntas para revisar una solución

- ¿Resuelve una necesidad real y actual?
- ¿Es la solución más simple que cumple el contrato?
- ¿Qué módulo cambiará si cambia este requisito?
- ¿Qué dependencias introduce?
- ¿Cómo se prueba y cómo se observa en producción?
- ¿Qué ocurre ante datos inválidos, fallos de red o permisos insuficientes?
- ¿Qué parte es reutilización real y qué parte es generalización prematura?
- ¿Afecta accesibilidad, seguridad, rendimiento o privacidad?

## Señales de alerta

- God objects o componentes enormes.
- Servicios que mezclan reglas de negocio con HTTP, UI o SQL.
- Abstracciones con un solo uso sin motivo.
- Duplicación de reglas de negocio.
- Configuración copiada sin comprenderla.
- Linter desactivado para ocultar problemas.
- Tests que solo comprueban implementación interna.
- Dependencias agregadas para resolver una línea de código.
