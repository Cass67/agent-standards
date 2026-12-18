# TypeScript / JavaScript Standards

Lightweight defaults when editing TS/JS.

## Style & Safety
- Follow the repo's `tsconfig.json`, ESLint, and Prettier/formatter config.
- Avoid `any` and `@ts-ignore`/`@ts-expect-error` unless strictly necessary and documented; narrow unknown/API inputs at boundaries.
- Handle async rejections (`try/catch` or `.catch`); avoid unawaited floating promises.
- Never embed secrets in client bundles or log sensitive tokens.

## Checks
- Required: run the repo's typecheck (`tsc --noEmit`), lint, and relevant test/build scripts.
