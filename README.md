# Homebrew tap for engmem

[engmem](https://github.com/AlejandroKolio/engmem) saves decisions and unfinished tasks locally so another coding agent can pick up the work.

## Install

To use an unpublished local checkout, first run `brew tap alejandrokolio/tap "file://$PWD"` from the root of this Git repository. Skip this step when installing from the published tap.

```sh
brew install alejandrokolio/tap/engmem
"$(brew --prefix engmem)/bin/engmem" --version
```

If you also use uv, pipx or a project virtual environment, run `type -a engmem`.
The first executable on your PATH configures the MCP interpreter. To use the
Homebrew copy in this shell, run

```sh
export PATH="$(brew --prefix engmem)/bin:$PATH"
engmem --version
```

## Connect an agent

Use the commands for the clients you work with. Git is required for the store and checkpoints.

```sh
engmem install --agent claude
engmem install --agent codex
engmem doctor --agent codex
```

Open a new session after setup. See the [guide](https://github.com/AlejandroKolio/engmem/blob/main/docs/guide.md) for other clients, store selection and handoffs.

## Upgrade

```sh
brew update
brew upgrade engmem
```

Refresh the agent setup using the same options and store you chose originally. Restart clients that keep an MCP server running. The formula uses Homebrew's stable `opt` path for the interpreter saved in MCP settings.

## Remove

Before uninstalling the CLI, run `engmem uninstall --agent <agent>` for each integration you want to remove. Use the same profile and store. For project installs, run it from the project root and include `--local` if you used it at setup. Then run `brew uninstall engmem`. Your memory store stays on disk.

## Updating the formula

After a release reaches PyPI, use its source archive URL and SHA-256. Match the Python resources to the runtime dependencies in that release's `uv.lock`. Verify the downloaded archives and run `brew style`, `brew audit` and `brew test` on the updated formula. Test an upgrade with existing Codex and Claude Desktop configurations. Their saved commands should still start MCP after cleanup of the previous version.
