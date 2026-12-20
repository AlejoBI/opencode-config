---
name: Engineering Safety
description: Protege datos, trabajo local y sistemas compartidos durante diseño, desarrollo, pruebas y operaciones
---

## Principio

El entorno local o sandbox no implica que sus datos sean descartables. Proteger primero el trabajo, los datos y la posibilidad de volver al estado anterior; actuar solo sobre el alcance necesario.

## Clasificar el entorno y el impacto

Antes de operaciones que cambien estado, identificar y registrar:

- entorno: local aislado, desarrollo compartido, staging o producción;
- recursos afectados: archivos versionados/no versionados, base de datos, volúmenes, servicios, cuentas, APIs y usuarios;
- reversibilidad, impacto, dependencias y responsable de los datos;
- si existen datos reales, personales, secretos, fixtures importantes o estado difícil de reconstruir.

No inferir que un entorno es seguro por su nombre, URL, rama, contenedor o ubicación en el disco. Si el entorno o el alcance no están claros, inspeccionar primero y preguntar antes de una acción irreversible.

## Operaciones destructivas o difíciles de revertir

Se consideran de riesgo, entre otras: borrar o sobrescribir archivos/datos; `reset`, `clean`, `drop`, `truncate`, `force`, limpieza de volúmenes; reemplazar configuraciones; regenerar fixtures; reescribir historial; migrar datos; desplegar o cambiar permisos.

Antes de ejecutarlas:

1. Explicar el recurso y alcance exacto, incluyendo archivos ignorados y cambios no confirmados.
2. Inspeccionar el estado actual con métodos de solo lectura. No imprimir secretos.
3. Verificar respaldo o rollback cuando el valor del estado lo justifique; comprobar que el respaldo sea utilizable, no solo que exista.
4. Preferir una alternativa aditiva, transaccional, idempotente y limitada al recurso necesario.
5. Obtener autorización explícita del usuario para borrado, sobrescritura, pérdida potencial, producción, datos compartidos o efectos externos. Una instrucción general de “trabajar en sandbox” no autoriza borrar.
6. Ejecutar una operación por vez y verificar el resultado y los recursos no afectados.

No eliminar ni sobrescribir trabajo sin seguimiento, datos locales o volúmenes que puedan contener información útil sin autorización explícita. Si una herramienta o test puede destruir datos, inspeccionar su configuración/comando antes de ejecutarlo y usar datos aislados.

## Secretos y privacidad

- No leer, copiar, registrar ni mostrar valores de `.env`, tokens, claves, cookies o credenciales.
- Confirmar que datos de prueba sean sintéticos o estén anonimizados antes de compartirlos con servicios externos.
- Mantener permisos mínimos y no ampliar exposición de red/puertos sin necesidad.
- En logs y reportes, redactar contenido sensible y conservar solo la evidencia necesaria.

## Pruebas y cambios de datos

- Usar bases, cuentas y archivos de prueba aislados; no apuntar pruebas destructivas a recursos compartidos o productivos.
- Verificar transacciones, idempotencia, integridad, restricciones, migración hacia adelante y estrategia de rollback.
- No aplicar migraciones remotas, ejecutar despliegues ni modificar datos compartidos sin instrucción explícita.
- Tras probar, limpiar únicamente artefactos creados por la propia prueba y solo si se identificaron con certeza.

## Reporte

Para una operación de riesgo, resumir antes de actuar: objetivo, entorno confirmado, alcance, riesgo, respaldo/rollback y autorización requerida. Después, registrar qué se ejecutó, resultado, evidencia y cualquier desviación.
