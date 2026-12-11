---
id: 0021-plan-review-01
title: Offline decision stack alignment plan review
status: active
owner: unassigned
last_verified: 2026-12-11
applies_to: ["wiki/work/0021-decision-stack-alignment/**"]
summary: Blind first-round plan review covering requirement traceability and repair verification.
---

# Plan review — round 01

- Work item: 0021-decision-stack-alignment
- Reviewed artifacts: `01-plan.md`, `02-criteria.md`, `03-tasks.md`, `04-product-contract.md`
- Reviewer: independent plan validator
- Date: 2026-12-11

## Verdict

**CONDITIONAL**

All four requirements have criteria and assigned work. The repair scenarios leave one integrity guarantee untested.

## Verification performed

Reviewed the plan, contract, criteria and tasks with numbered lines. U1 covers the plugin and native pins, U2 covers artifact integrity and cache compatibility, and U3 covers configuration validation. The plan describes rollback of plugin and native pins together and preservation of the cache. Recorded commands run from the repository root follow.

```text
$ rg -n '^### U|^## Risks|^## Rollback' wiki/work/0021-decision-stack-alignment/01-plan.md
21:### U1. Upgrade the ONNX plugin
32:### U2. Pin and verify checkpoint installation
44:### U3. Validate supported agent settings
59:## Risks
67:## Rollback
$ sed -n '13p' wiki/work/0021-decision-stack-alignment/02-criteria.md
| AC-002 | R-001 | All four default artifact URLs use their verified revision. During download or repair, reuse, promotion and retry are restricted to verified file contents. | Check manifest and local fixture tests for pinned request, digest verification, and failure recovery. | An altered transfer is named in the error and is never published. |
$ sed -n '38,42p' wiki/work/0021-decision-stack-alignment/01-plan.md
| Scenario | Category | Input | Action | Expected outcome | Covers |
|---|---|---|---|---|---|
| Pinned installation | Happy path | Pinned file record and known bytes | Fetch the file | The request uses the expected revision and the verified file is published | R-001 |
| Damaged transfer | Error | Altered bytes or interrupted response | Attempt installation, then retry with verified bytes | Error names the failed artifact, no bad file is promoted, and the retry succeeds | R-001, AE-001 |
| Old complete cache | Integration | Existing valid cache | Open again offline | No download or rewrite occurs | R-002, AE-002 |
```

## Findings

### F-001 — No scenario exercises an already-damaged file during cache repair

- Severity: BLOCKER
- Location: `wiki/work/0021-decision-stack-alignment/01-plan.md:40`
- Criterion affected: AC-002 (R-001)
- Observation: The scenario matrix covers a fresh transfer, transfer failure with retry, and a valid complete cache. None begins with an incomplete cache containing a damaged existing file or with a damaged local copy offered for adoption.
- Why it matters: A repair that trusts existing files while verifying every network response could satisfy every scenario in U2 and still open unverified bytes.

## Recurrence check

- Previous round: none — first round
- Recurring findings: none
- Oscillating: no

## Routing

| Finding | Belongs to phase |
|---|---|
| F-001 | Plan |
