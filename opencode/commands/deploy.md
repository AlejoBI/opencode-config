---
description: Build + test + deploy según entorno
agent: build
---

Prepara el pipeline de deploy para el entorno indicado ($ARGUMENTS o dev por defecto).

**Regla obligatoria:** nunca ejecutes un despliegue automáticamente. Ningún
entorno, incluido dev/staging, sale a la nube hasta que el usuario valide el
informe y autorice explícitamente ese deploy concreto.

Pasos:
1. Detecta el stack (Vercel, Railway, Docker, etc.)
2. Corre build
3. Ejecuta tests
4. Si todo OK, muestra un preview con:
   - proveedor, proyecto y entorno;
   - comando exacto que se ejecutaría;
   - cambios, migraciones y recursos afectados;
   - URL esperada y riesgos conocidos.
5. Detente y solicita confirmación explícita para ese entorno.
6. Solo después de la confirmación, ejecuta el deploy y reporta URL y estado.

Para producción, exige una confirmación separada aunque el usuario haya
autorizado previamente dev/staging. Si hay migraciones remotas, requieren una
confirmación adicional y nunca deben ocultarse dentro del comando de deploy.

Si no hay un pipeline configurado, sugiere cómo configurarlo.
