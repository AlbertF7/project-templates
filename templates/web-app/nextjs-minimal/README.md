# PROJECT_NAME

> Minimal Next.js web application with TypeScript and the App Router.

**Template version:** 1.0.0

---

## Purpose

A clean starting point for Next.js web applications. Includes TypeScript, the
App Router, and a minimal set of tooling. No UI library, no auth, no ORM —
add what you need.

---

## Stack

- Node.js 22
- TypeScript 5
- Next.js 15
- React 19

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
│   └── app/
│       ├── layout.tsx
│       └── page.tsx
├── next.config.ts
├── tsconfig.json
├── package.json
└── README.md
```

---

## Placeholders

| Token          | Where used                          |
|----------------|-------------------------------------|
| `PROJECT_NAME` | README.md, src/app/layout.tsx       |
| `PACKAGE_NAME` | package.json name, LICENSE          |
| `YEAR`         | LICENSE                             |

---

## License

Copyright YEAR PACKAGE_NAME contributors.
Licensed under the [Apache License, Version 2.0](LICENSE).
