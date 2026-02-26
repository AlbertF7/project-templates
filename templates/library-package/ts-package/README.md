# PROJECT_NAME

> Minimal TypeScript library package.

**Template version:** 1.0.0

---

## Purpose

A clean starting point for publishing TypeScript packages to npm. Includes ESM
output, declaration files, and a minimal exports map. No bundler — plain `tsc`
is enough for most libraries.

---

## Stack

- Node.js 22
- TypeScript 5

---

## Requirements

| Tool | Version |
|------|---------|
| Node | `>=22`  |
| pnpm | `>=9`   |

---

## Quickstart

```sh
git clone <repo-url> PROJECT_NAME
cd PROJECT_NAME
pnpm install
pnpm dev
```

---

## Scripts

| Command       | Description                        |
|---------------|------------------------------------|
| `pnpm dev`    | Start development server / watcher |
| `pnpm build`  | Compile / bundle for production    |
| `pnpm test`   | Run the test suite                 |
| `pnpm lint`   | Check code style and types         |
| `pnpm format` | Auto-format source files           |

---

## Structure

```
PROJECT_NAME/
├── src/
│   └── index.ts
├── tsconfig.json
├── package.json
└── README.md
```

---

## Placeholders

| Token          | Where used                    |
|----------------|-------------------------------|
| `PROJECT_NAME` | README.md                     |
| `PACKAGE_NAME` | package.json name, LICENSE    |
| `YEAR`         | LICENSE                       |

---

## License

Copyright YEAR PACKAGE_NAME contributors.
Licensed under the [Apache License, Version 2.0](LICENSE).
