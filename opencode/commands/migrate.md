---
description: Gestiona migraciones de base de datos
agent: build
---

Gestiona migraciones de base de datos según el comando.

Las migraciones locales se pueden preparar y verificar normalmente. No ejecutes
migraciones remotas ni alteres datos compartidos sin mostrar primero el comando,
la base de datos, el entorno, el impacto esperado y pedir confirmación explícita.

Usos:
- /migrate create <nombre>  → Crea nueva migración
- /migrate run              → Ejecuta migraciones pendientes
- /migrate rollback         → Revierte última migración
- /migrate status           → Muestra estado de migraciones

Detecta el ORM/herramienta (Prisma, TypeORM, Drizzle, Knex, Alembic, etc.)
y usa los comandos apropiados.
