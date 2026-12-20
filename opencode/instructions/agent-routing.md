# Automatic agent and model routing

Apply these rules in `build`, `plan`, and `delivery-orchestrator`. Keep the active primary model on GPT-6 Luna unless an agent below is explicitly selected. Agent model assignments are defined in each agent file/config; do not silently change providers or model IDs.

## Route by task and risk

- **Small, local, low-risk change:** `build` works directly. Use `verifier` when code or configuration behavior changed; do not add planning/review agents for trivial edits.
- **Unclear users, behavior, or acceptance criteria:** delegate `business-analyst` to produce a compact requirement/acceptance brief before implementation.
- **Multiple files, layers, dependencies, or a medium-sized feature:** delegate `planner` for a concise plan. Use `solution-architect` only when there are meaningful architecture, data, security, integration, or compatibility decisions.
- **New UI, major UI redesign, responsive interaction, or visual-design complaint:** delegate `frontend-designer` before implementation. Pass its UI brief and acceptance checks to `build`; inspect the rendered result when browser tooling is available.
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
