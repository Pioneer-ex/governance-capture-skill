# governance-capture

`governance-capture` is a reusable skill for turning AI mistakes, regressions, and near-misses into durable governance rules instead of one-off notes.

## What It Does

- Captures repeated AI failure modes as incidents
- Pushes the operator to choose global vs. repo-local scope
- Encourages hard gates for scriptable failures
- Standardizes the reporting format for governance updates

## Prerequisite

This skill is meant to work with an AI governance registry and generator workflow. The default instructions assume the governance toolkit is installed at `~/.ai-governance`.

## Repository Layout

```text
governance-capture/
  SKILL.md
install.sh
```

## Install

The repository keeps one canonical source copy in `governance-capture/` and installs runtime links into official client skill directories.

### Claude Code

Claude Code user skills live under:

```text
~/.claude/skills/<skill-name>/SKILL.md
```

### Codex

OpenAI's Codex docs describe user skills under:

```text
~/.agents/skills/<skill-name>/SKILL.md
```

Some Codex setups also use the installer-managed local skill directory:

```text
$CODEX_HOME/skills
```

When `CODEX_HOME` is not overridden, that is commonly:

```text
~/.codex/skills
```

### Install Command

Run:

```bash
./install.sh
```

That script creates symlinks for:

- `~/.claude/skills/governance-capture`
- `~/.agents/skills/governance-capture`
- `~/.codex/skills/governance-capture`

## Usage

Use the skill when you want an AI mistake converted into a persistent safeguard.

Typical trigger phrases:

- `记录这个错误`
- `加入治理库`
- `把这次问题变成规则和门禁`
- `$governance-capture`

## Notes

- This repo intentionally avoids machine-specific absolute paths.
- Add your preferred open-source license before wider redistribution if you want downstream usage rights to be explicit.
