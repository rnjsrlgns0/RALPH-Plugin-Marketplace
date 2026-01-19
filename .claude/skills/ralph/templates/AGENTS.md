# AGENTS.md - Project Configuration for RALPH

This file configures how RALPH operates in your project. Keep it succinct - bloated configuration pollutes every loop's context.

## Build & Run

Succinct rules for how to BUILD the project:

```bash
# Install dependencies
npm install  # or: yarn, pnpm install, pip install -r requirements.txt

# Build
npm run build  # or: yarn build, make, cargo build

# Run development server
npm run dev  # or: yarn dev, python main.py
```

## Validation

Run these commands after implementing to get immediate feedback.
RALPH will enforce these as backpressure - changes won't be committed until all pass.

```bash
# Tests (REQUIRED)
npm test
# or: pytest, cargo test, go test ./..., jest

# Type checking (if applicable)
npm run typecheck
# or: mypy ., tsc --noEmit, cargo check

# Linting (if applicable)
npm run lint
# or: ruff check ., eslint ., cargo clippy
```

### Custom Validation Commands

Add project-specific validation:

```bash
# Example: Check for console.log statements
# grep -r "console.log" src/ && exit 1 || exit 0

# Example: Verify no TODO comments
# ! grep -r "TODO" src/

# Example: Run integration tests
# npm run test:integration
```

## Operational Notes

Succinct learnings about how to RUN the project:

### Environment Setup
- Required env vars: `DATABASE_URL`, `API_KEY`
- Config file: `.env.local` or `config/settings.json`

### Common Issues
- If tests fail with "connection refused": start local database first
- If build fails with memory error: increase Node heap size

## Codebase Patterns

Document patterns that RALPH should follow:

### File Organization
```
src/
├── components/   # React/Vue components
├── lib/          # Shared utilities
├── services/     # API and business logic
└── types/        # TypeScript types
```

### Naming Conventions
- Components: PascalCase (`UserProfile.tsx`)
- Utilities: camelCase (`formatDate.ts`)
- Constants: SCREAMING_SNAKE_CASE
- Files: kebab-case for non-component files

### Code Style
- Use async/await over .then()
- Prefer const over let
- Export types separately from implementations
- Write tests alongside implementation

### Import Order
1. External packages
2. Internal absolute imports
3. Relative imports
4. Type imports

## Stop Conditions

RALPH will stop the loop when:
- [ ] File `.ralph-stop` is created
- [ ] All tasks in IMPLEMENTATION_PLAN.md are complete
- [ ] Maximum iterations reached (if specified)
- [ ] Critical error occurs (3+ consecutive failures)

To manually stop: `touch .ralph-stop`

## Subagent Configuration

For complex projects, configure parallel execution:

```yaml
# Search/analysis tasks
search_agents: 10  # Max parallel Sonnet agents for codebase search

# Complex reasoning
use_opus_for:
  - Architecture decisions
  - Debugging complex issues
  - Spec inconsistency resolution
```

---

*Last updated: [DATE]*
*Project: [PROJECT_NAME]*
