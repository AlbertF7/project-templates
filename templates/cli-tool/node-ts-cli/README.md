# PROJECT_NAME

> Minimal TypeScript CLI tool for Node.js.

**Template version:** 1.0.0

---

## Purpose

A lean starting point for Node.js command-line tools built with TypeScript.
Includes basic argument handling, a `bin` entry, and a build pipeline. No
third-party argument parser — add one only when you need it.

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

To build and link globally:

```sh
pnpm build
npm link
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

| Token          | Where used                           |
|----------------|--------------------------------------|
| `PROJECT_NAME` | README.md, src/index.ts              |
| `PACKAGE_NAME` | package.json name + bin, LICENSE     |
| `YEAR`         | LICENSE                              |

---

## License

Copyright YEAR PACKAGE_NAME contributors.
Licensed under the [Apache License, Version 2.0](LICENSE).
