---
description: Build, lint, test, and prepare deployment
---

Execute the following release pipeline step-by-step. Stop immediately if any step fails:

1. Run `npm run lint` and fix any formatting or lint issues.
2. Run `npm run test` to ensure all unit and integration tests pass.
3. Run `npm run build` to verify the production bundle compiles cleanly.
4. Summarize the changes in `git diff --stat` and ask for confirmation before pushing.