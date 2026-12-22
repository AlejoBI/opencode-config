# Project instructions

## Language

- Explain decisions and user-facing text in Spanish unless the project says otherwise.
- Keep code, identifiers, filenames and commit messages in English unless the local convention differs.

## Before editing

1. Read this file, `README.md` and the project's architecture/operation docs.
2. Inspect the actual scripts and dependencies instead of assuming the stack.
3. State the goal, scope, files owned and definition of done.
4. Preserve existing conventions and reusable components.

## Context pack

Before starting non-trivial work, identify the project profile and read the relevant files:

- `project-context.md` when present;
- the matching profile under `templates/project-profiles` or the project's own profile;
- requirements, architecture, ADRs and project review;
- actual scripts and dependency manifests.

Keep the source of truth clear: the team's selected project tracker for operational state, GitHub for code and technical documents, Obsidian for reusable knowledge, and accepted documents for contracts and delivery.

## Quality gate

Before declaring work complete, run the project's available checks:

1. formatter check;
2. lint and typecheck;
3. unit/integration tests;
4. build;
5. E2E/browser checks when relevant;
6. `git diff --check`.

Report commands and results. Mark checks as `PASSED`, `FAILED` or `NOT RUN`.

## Engineering principles

- Aplicar SOLID, KISS, DRY y YAGNI de forma proporcional al problema.
- Mantener alta cohesión y bajo acoplamiento.
- Preferir composición cuando simplifique el diseño.
- No introducir patrones, capas, dependencias o abstracciones sin necesidad demostrada.
- No desactivar linter, typecheck o tests para ocultar problemas.
- Validar entradas, permisos, errores, seguridad, accesibilidad y observabilidad según el tipo de proyecto.

## Safety

- Never read, print, commit or expose secret values from `.env` files.
- Work locally by default. Never push, publish, deploy, apply remote migrations, change production data, write to GitHub or another external service, or delete resources without a preview and explicit confirmation for that exact operation.
- Passing tests is evidence, not authorization. A quality gate never grants permission to publish or deploy.
- Treat every staging and development deployment as external and requiring confirmation; production always requires a separate confirmation.
- Keep external writes narrow: execute only the commands and changes included in the approved preview.
- Keep one responsibility per change; do not mix feature work with unrelated cleanup.
- If a contract, shared database, API or external consumer changes, identify all affected repositories before editing.

## Project review

Every project should maintain a review document covering architecture, security, UX, performance, tests, formatter, linter, documentation, deployment and open risks. Update it when a meaningful architectural or operational decision changes.
