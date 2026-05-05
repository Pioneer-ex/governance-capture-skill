---
name: governance-capture
description: Use when the user wants an AI mistake, regression, or near-miss turned into a persistent rule, hook, or review gate so it does not recur
---

# Governance Capture

Turn a mistake into a durable safeguard. Do not stop at note-taking.

## When To Use

- The user says `记录这个错误`
- The user says `加入治理库`
- The user says `把这次问题变成规则和门禁`
- A repeated AI failure pattern becomes visible
- A near-miss reveals a missing review rule or scriptable gate

## Required Outcome

Every captured mistake must end in one of these:

1. A review-only rule in the generated governance docs
2. A hard gate in hooks or CI
3. Both

## Workflow

1. Describe the failure precisely
   State what happened, why it was wrong, and what correct behavior should have been.
2. Classify scope
   Choose `global` if the mistake can recur across repos or models.
   Choose repo-local only when the rule depends on one codebase.
3. Decide enforcement level
   If scriptable, add or update a detector.
   If not scriptable, add a review-only rule with concrete reviewer language.
4. Update the registry
   Global registry: `~/.ai-governance/registry/incidents.json`
   Repo override: `<repo>/.ai-governance.json`
5. Regenerate outputs
   Run `python3 ~/.ai-governance/bin/gov.py generate`
6. If code behavior was involved, add a regression test in the current repo when possible
7. Report the result
   Include incident id, scope, hard/soft status, and remaining blind spots

## Minimum Reporting Format

- `Incident:` id
- `Scope:` global or repo
- `Enforcement:` review-only, warn, or fail
- `Generated:` which docs or hooks changed
- `Gap:` what still cannot be programmatically enforced

## Anti-Patterns

- Writing a note but no rule
- Writing a rule but no detector when the pattern is scriptable
- Making a detector repo-specific when the failure mode is cross-repo
- Recording a vague title like `be more careful next time`
