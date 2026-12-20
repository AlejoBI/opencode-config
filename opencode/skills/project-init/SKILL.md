---
name: Project Init
description: Audita e inicializa proyectos con herramientas de calidad adecuadas al stack, preservando configuraciones existentes
---

## Objetivo

Preparar un proyecto para trabajar con calidad sin imponer una tecnología incorrecta ni sobrescribir trabajo existente.

## Flujo obligatorio

### 1. Descubrimiento

Inspeccionar antes de editar:

- `AGENTS.md`, `README.md` y documentación existente;
- `package.json`, lockfile y scripts;
- lenguaje, framework y package manager;
- configuraciones de ESLint, Prettier, TypeScript, tests y CI;
- estructura de carpetas y convenciones existentes;
- estado de Git, archivos no rastreados, ignorados y datos locales que no deben perderse;
- límites entre local/sandbox, recursos compartidos, staging y producción;
- secretos y archivos ignorados sin imprimir sus valores.

### 2. Auditoría

Clasificar cada herramienta como:

- ya configurada y correcta;
- configurada pero incompleta;
- ausente;
- incompatible o conflictiva;
- pendiente de decisión.

### 3. Propuesta

Mostrar antes de modificar:

- archivos a crear o actualizar;
- dependencias a instalar;
- scripts a añadir;
- reglas que se activarán;
- conflictos y decisiones pendientes;
- comandos de verificación;
- impacto y posibilidad de rollback.
- riesgos para datos, archivos locales, servicios y usuarios; respaldo/rollback necesario.

### 4. Aprobación

No instalar paquetes ni modificar archivos hasta recibir confirmación explícita del usuario.

### 5. Aplicación

Aplicar solo lo aprobado. Mantener versiones compatibles con el proyecto y usar el package manager detectado.

### 6. Verificación

Ejecutar cuando existan:

1. formatter check;
2. linter;
3. typecheck;
4. tests unitarios/integración;
5. build;
6. E2E;
7. `git diff --check`.

## Recomendaciones por stack

### JavaScript / TypeScript

- ESLint con flat config cuando sea compatible.
- Prettier como formatter único.
- `eslint-config-prettier` para evitar conflictos de formato.
- TypeScript strict cuando el proyecto lo permita.
- Plugins del framework solo si son compatibles y necesarios.
- Scripts estándar: `format`, `format:check`, `lint`, `typecheck`, `test`, `build`.

### React / Vite / Ionic

- Reglas React y hooks según las versiones instaladas.
- JSX/TSX accesible cuando aplique.
- Tests de componentes y E2E según el stack existente.

### Node / backend

- Validación de entradas, errores explícitos y logging seguro.
- Tests de contratos e integración.
- Revisión de autenticación, autorización, rate limits y secretos.

### Otros lenguajes

Detectar las herramientas idiomáticas del ecosistema en vez de instalar ESLint o Prettier donde no correspondan.

## Reglas de seguridad

- No leer ni imprimir secretos.
- No sobrescribir configuraciones existentes sin comparar y justificar.
- No actualizar todas las dependencias por defecto.
- No modificar producción, migraciones remotas ni despliegues.
- Aplicar `engineering-safety` antes de limpiar, resetear, sobrescribir, regenerar datos o tocar volúmenes.
- Un entorno local o sandbox no autoriza borrar datos; conservar archivos ignorados y no rastreados hasta confirmar su naturaleza.
- No ejecutar scripts de setup, tests o migraciones antes de revisar si modifican o destruyen recursos persistentes.
- No desactivar reglas para hacer pasar el linter sin registrar el motivo.
