# Automatic agent and model routing

Apply these rules in `build`, `plan`, and `delivery-orchestrator`. Keep the active primary model on GPT-6 Luna unless an agent below is explicitly selected. Agent model assignments are defined in each agent file/config; do not silently change providers or model IDs.

## Route by task and risk

- **Small, local, low-risk change:** `build` works directly. Use `verifier` when code or configuration behavior changed; do not add planning/review agents for trivial edits.
- **Unclear users, behavior, or acceptance criteria:** delegate `business-analyst` to produce a compact requirement/acceptance brief before implementation.
- **Multiple files, layers, dependencies, or a medium-sized feature:** delegate `planner` for a concise plan. Use `solution-architect` only when there are meaningful architecture, data, security, integration, or compatibility decisions.
- **New UI, major UI redesign, responsive interaction, or visual-design complaint:** delegate `frontend-designer` before implementation. Pass its UI brief and acceptance checks to `build`; inspect the rendered result when browser tooling is available.
- **Significant UI change after implementation:** delegate `ui-auditor` for an independent, read-only review of the rendered result when a local page is available, plus responsive behavior, keyboard/accessibility, states, and design-guideline findings. Do not run it for routine text or one-line style changes.
- **Large or unfamiliar repository with repeated structural questions:** use the local Graphify skill when a code graph will save repeated broad reads. First confirm the `graphify` CLI is installed and on PATH; do not install it automatically. On first build, use `graphify extract . --code-only` followed by `graphify cluster-only . --no-label`; this parses code locally without model calls. If a graph already exists, query it first and use `graphify update .` only when code has changed. Never invoke semantic extraction, cloud Graphify, remote graph MCP, model-based labels, or graphing of documents/media unless the user explicitly asks. Treat graph results as navigation hints and verify important claims against current source. Do not add generated `graphify-out/` files to commits unless requested.
- **Medium/high-risk code, full-stack boundary changes, data/auth/security work, or significant UI:** delegate `reviewer` after implementation and `verifier` for applicable quality gates.
- **High risk** (auth/permissions, personal data, payments, migrations, production, external contracts): use analyst → architect → planner → build → reviewer → verifier; document decisions and stop at the approval gates in the orchestrator and `engineering-safety`.
- Use `technical-writer` only when requirements, architecture, operation, or release documentation actually needs updating.

## Behavior of primary agents

- `build` may use the routes above but keeps implementation local and scoped. It does not need `delivery-orchestrator` for a small task.
- `plan` stays read-only and never delegates implementation. It may use `business-analyst`, `planner`, `solution-architect`, or `frontend-designer` for analysis, then returns a plan.
- `delivery-orchestrator` is for requests that need an end-to-end cycle. Follow `agent-orchestration`, select only relevant phases, and pass each agent a small context pack and an explicit output contract.
- Do not call every agent by default. Explain only meaningful escalation/blocking decisions; continue automatically through approved local work.

## Model and token policy

- `build`, `plan`, analyst, planner, verifier, writer, and delivery orchestration use GPT-6 Luna.
- `solution-architect`, `frontend-designer`, and `reviewer` use GPT-6.3 Astra. Invoke them only under the triggers above, not for every task.
- Give each child only relevant files, requirements, constraints, prior findings, and a bounded deliverable; avoid resending full conversation/context when a summary is sufficient.
- A model appearing in `opencode models` is not proof of plan entitlement or remaining quota. If a configured model is unavailable or quota-limited, report the exact failure and ask before switching to a different provider/model. Do not silently downgrade a design/review gate.
- Never delegate a destructive action to bypass `engineering-safety` or an approval gate.
