# scripts/

Helper scripts for scaffolding new projects and validating existing templates.

---

## new.sh (Linux / macOS)

Scaffolds a new project from a template.

**Usage**

```bash
./scripts/new.sh <template> <destination> [--git]
```

**Arguments**

| Argument | Description |
|---|---|
| `template` | Path relative to `templates/` — e.g. `api-service/node-fastify-minimal` |
| `destination` | Directory to create for the new project |

**Options**

| Option | Description |
|---|---|
| `--git` | Run `git init` and create an initial commit in the destination |
| `-h, --help` | Print usage |

**What it does**

1. Verifies the requested template exists under `templates/`.
2. Refuses to overwrite an existing destination path.
3. Prompts interactively for `PROJECT_NAME`, `PACKAGE_NAME` (defaults to a slug derived from the project name), and `YEAR` (defaults to the current year).
4. Copies the template directory to the destination.
5. Replaces all placeholder tokens (`PROJECT_NAME`, `PACKAGE_NAME`, `YEAR`) in every text file.
6. Optionally initialises a git repository with an initial commit.

---

## new.ps1 (Windows — PowerShell)

Functionally identical to `new.sh`, written for PowerShell on Windows.

**Usage**

```powershell
.\scripts\new.ps1 <Template> <Destination> [-Git]
```

**Parameters**

| Parameter | Description |
|---|---|
| `Template` | Path relative to `templates\` — e.g. `api-service\node-fastify-minimal` |
| `Destination` | Directory to create for the new project |
| `-Git` | Run `git init` and create an initial commit in the destination |

**What it does**

Same steps as `new.sh`: validates the template, refuses to overwrite, prompts for placeholder values, copies the template, replaces tokens, and optionally initialises git.

---

## validate.sh (Linux / macOS)

Validates one or all templates against the project's quality standards.

**Usage**

```bash
./scripts/validate.sh [template]
./scripts/validate.sh -h | --help
```

**Arguments**

| Argument | Description |
|---|---|
| `template` | Optional path relative to `templates/`. If omitted, every template is validated. |

**Checks performed per template**

| # | Check | Details |
|---|---|---|
| 1 | **Naming** | The type directory must be one of the valid types (`web-app`, `static-site`, `api-service`, `cli-tool`, `library-package`); the template name must be lowercase alphanumeric with hyphens. |
| 2 | **Required files** | `README.md`, `.gitignore`, and `LICENSE` must all be present. `README.md` must contain the six required sections: Purpose, Stack, Requirements, Quickstart, Scripts, Structure. |
| 3 | **Placeholder tokens** | `README.md` must contain `PROJECT_NAME`; `LICENSE` must contain `YEAR`; `package.json` (if present) must have `PACKAGE_NAME` in its `name` field. |
| 4 | **Secrets** | Scans every text file for private keys, AWS access key IDs, GitHub personal access tokens, hardcoded credentials, and committed `.env` files. |

**Exit codes**

| Code | Meaning |
|---|---|
| `0` | All checks passed |
| `1` | One or more violations found |
