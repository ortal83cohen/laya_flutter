# Acceptance criteria: Offline decision stack alignment

## Frozen

- Frozen at first implementation handoff, 2026-12-11.
- Frozen by main agent.

## Criteria

| ID | Traces | Criterion | Check | Negative case |
|---|---|---|---|---|
| AC-001 | R-004 | Flutter resolves the root and example to plugin 1.10.0 or compatible 1.x. Each tracked Apple lock pins the exact native version and tag revision used by the plugin minimum. | Inspect both Pub resolutions and compare parsed Apple pins with upstream Swift manifests and tag. | A previous Pub or Swift version fails the comparison. |
| AC-002 | R-001 | All four default artifact URLs use their verified revision. During download or repair, reuse, promotion and retry are restricted to verified file contents. | Check manifest and local fixture tests for pinned request, digest verification, and failure recovery. | An altered transfer is named in the error and is never published. Wrong-digest bytes in a partial cache or host candidate are never reused, even when a repair is interrupted after restoring a missing file. |
| AC-003 | R-002 | A valid complete cache bypasses download and existing local bundle loading stays offline. | Run warm-cache and local-bundle tests. | An incomplete cache reaches the downloader and a malformed local bundle fails locally. |
| AC-004 | R-003 | Supported optional fields use their established defaults. Sequential packing remains supported. Explicit unsupported layouts and malformed calibration containers identify the invalid field before native session creation. | Run config and loader tests against supported settings and sequential and invalid cases. | Unsupported layout or invalid calibration does not open a native session. |

## Non-functional criteria

The existing CI suite passes on its pinned Flutter SDK. Native host and device observations are recorded separately.

## Explicitly not required

A new inference engine, changing published weights, and measured device parity or performance on this workstation.

## Verdict log

Implementation review is recorded under the validation directory.

| Round | Date | Verdict | Report |
|---|---|---|---|
| 01 | 2026-12-11 | PASS | [Independent implementation review](validation/impl-review-01.md) |
