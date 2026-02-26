# Project Templates Library -- Roadmap

Tracks open implementation work, phased delivery, and long-term direction.

------------------------------------------------------------------------

## Phase 1 -- Foundation

1.  Initialize repository structure.
2.  Add LICENSE (Apache-2.0).
3.  Add .editorconfig.
4.  Add root README (blueprint).
5.  Add CONTRIBUTING.md (naming rules, required files, placeholder usage, quality checklist).
6.  Add CODE_OF_CONDUCT.md.
7.  Commit baseline structure.

------------------------------------------------------------------------

## Phase 2 -- Standards Layer

1.  Create standards/README_TEMPLATE.md
2.  Create standards/PLACEHOLDERS.md
3.  Add standardized .gitignore files per stack.
4.  Document placeholder tokens:
    -   **PROJECT_NAME**
    -   **PACKAGE_NAME**
    -   **YEAR**
5.  Document standard pnpm commands in standards/README_TEMPLATE.md:
    -   pnpm dev
    -   pnpm build
    -   pnpm test
    -   pnpm lint
    -   pnpm format

------------------------------------------------------------------------

## Phase 3 -- Generator Scripts ✓

Create:

scripts/new.sh
scripts/new.ps1

Required behavior:

-   Copy selected template
-   Replace placeholders
-   Refuse overwrite
-   Print next steps

Optional:

-   --git flag to initialize repository

------------------------------------------------------------------------

## Phase 4 -- Validator Script

Create:

scripts/validate.sh

Must validate:

-   Naming conventions
-   Required files exist
-   No secrets committed
-   No unresolved placeholders

------------------------------------------------------------------------

## Phase 5 -- CI Integration

Add:

.github/workflows/ci.yml

CI should:

-   Run validate.sh
-   Fail on violations

------------------------------------------------------------------------

## Phase 6 -- Foundational Templates

Build 7 templates:

1.  static-site/html-minimal
2.  web-app/nextjs-minimal
3.  api-service/node-js-minimal
4.  api-service/node-ts-minimal
5.  api-service/node-fastify-minimal
6.  cli-tool/node-ts-cli
7.  library-package/ts-package

Each template must boot successfully on fresh clone.

------------------------------------------------------------------------

## Phase 7 -- Template Versioning ✓

For each completed template:

1.  Add a version field to the template README (e.g. `Version: 1.0.0`).
2.  Or create a `template.json` with version and metadata.
3.  Document breaking changes in a CHANGELOG or inline in the template README.

------------------------------------------------------------------------

## Phase 8 -- Real Usage Testing

Use at least two templates in real projects. Refine based on friction
before expanding.

------------------------------------------------------------------------

## Long-Term Direction

Do not scale complexity before real-world usage validates need.

-   Add automated dependency update bot.
-   Maintain and extend `scripts/new.sh` / `scripts/new.ps1` as usage grows.
-   Add documentation site (optional).
