# Agent Rules

- Read `ai-context/README.md` before changing application code.
- Read `ai-context/workflow.md` to determine the current stage.
- Read `ai-context/assignment.md` for assignment requirements.
- Read `design/README.md` before implementing or adjusting UI after the design stage.
- Treat current code as the truth for implemented behavior.
- When code and documentation drift because of manual edits, inspect the code and update the docs before continuing.
- Complete only the requested/current workflow stage.
- Stop at the stage boundary and wait for explicit approval.
- Keep automated tests minimal and limited to the data and domain layers unless the user explicitly changes this policy.
- Resolve app dependencies through the custom DI composition root; do not add an external DI framework.
- Keep each Cubit under `application/cubit/<name>_cubit/` with state and provider in separate files.
- Every Cubit must expose feature-named Builder, Listener, and Selector typedefs plus a static context accessor.
- Do not perform git operations unless explicitly requested by the user in the current turn.
