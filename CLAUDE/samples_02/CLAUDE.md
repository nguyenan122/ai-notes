# Project Context & Rules

## Tech Stack
- **Language:** TypeScript / Node.js
- **Framework:** Next.js (App Router)
- **Database:** PostgreSQL with Prisma
- **Testing:** Vitest

## Key Commands
- `npm run dev`: Start development server
- `npm run build`: Build for production
- `npm run test`: Run test suite
- `npm run lint`: Check code style

## Coding Standards
- Use strict TypeScript types; avoid `any`.
- Prefer functional components and hooks.
- Keep functions small, pure, and single-purpose.
- Always handle errors explicitly using try/catch or Result patterns.

## Workflow Rules
- Before modifying database schemas, explain the migration plan.
- Run linter and relevant tests after making code changes.
- Keep this file concise (under 200 lines).