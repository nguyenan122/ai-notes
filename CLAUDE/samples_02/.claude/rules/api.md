---
paths:
  - "src/api/**/*"
  - "src/app/api/**/*"
---

# API Route Rules

- Validate all incoming request bodies and query parameters using `zod`.
- Return standardized JSON responses: `{ success: boolean, data?: T, error?: string }`.
- Always return appropriate HTTP status codes (`400`, `401`, `403`, `404`, `500`).
- Never leak raw database error stack traces to the client.