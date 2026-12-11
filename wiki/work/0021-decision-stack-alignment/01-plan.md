# Plan: Offline decision stack alignment

## Goal

Default model downloads are reproducible and visibly reject damaged files. Model load diagnoses settings that the Dart runtime cannot read. The library and example resolve the newer ONNX plugin through normal dependency resolution.

## Approach

Keep the current graph contract and ONNX engine. U1 updates plugin resolution and the native dependency pins. U2 fixes the default artifact source and validates new or recovered files during installation. U3 checks model configuration before the library uses it. The units own distinct files and build against the current public API.

## Why this approach

The [research](00-research.md) found an upstream plugin release that updates the runtime without changing the model API. Keeping floating model downloads risks mixing incompatible weights and metadata. Switching the default to MediaPipe would mix an engine comparison with a checkpoint change. For Snake, a future candidate needs evidence against the selected fine-tune on the actual board.

## Product contract

U1 covers R-004, U2 covers R-001 and R-002, and U3 covers R-003. The [requirements and examples](04-product-contract.md) define observable behavior.

## Units

### U1. Upgrade the ONNX plugin

Done when the root dependency requires 1.10.0 or compatible and both entry points resolve it. Each tracked Swift package pin matches the verified dependency version and tag revision in the minimum plugin release. Preserve the Swift lock schema. A host without Xcode can check the dependency declarations and exact pin while recording Apple build coverage as unverified. Keep the publicly declared SDK floor.

Files it may touch are the root pubspec and the six tracked Apple Swift package locks. Add the direct checksum dependency needed by U2 in the root pubspec.

| Scenario | Category | Input | Action | Expected outcome | Covers |
|---|---|---|---|---|---|
| Runtime upgrade | Integration | Root and example package | Resolve dependencies | Both select the declared runtime and Apple pins match the version and revision required by its Swift manifests | R-004, AE-004 |
| Old dependency | Error | 1.8.5 Dart pin or 1.23.1 Swift pin | Compare against the declared runtime requirements | The mismatch is identified | R-004 |

### U2. Pin and verify checkpoint installation

Done when all four default downloads use the verified revision and each artifact added or retained during repair matches its SHA-256. Stream large files and isolate staging for retries, removing candidate staging files after error. A repair interrupted after one artifact succeeds must still be recognized as incomplete until all four have been verified. Keep the complete cache fast path, custom bundles, and verified host-copy reuse. Cover download behavior with small local fixtures and the existing offline tests.

Files it may touch are the default loader in library.dart, checkpoint_store.dart, related private artifact sources, and dedicated checkpoint download and store tests.

| Scenario | Category | Input | Action | Expected outcome | Covers |
|---|---|---|---|---|---|
| Pinned installation | Happy path | Pinned file record and known bytes | Fetch the file | The request uses the expected revision and the verified file is published | R-001 |
| Damaged transfer | Error | Altered bytes or interrupted response | Attempt installation, then retry with verified bytes | Error names the failed artifact, no bad file is promoted, and the retry succeeds | R-001, AE-001 |
| Damaged retained file | Error | Incomplete cache or a local host candidate with an existing wrong-digest file of the right size | Repair the cache and interrupt a replacement after another missing file has been restored | Wrong-digest bytes are not reused, a later open does not treat the incomplete repair as warm, and the next valid attempt finishes | R-001, AE-001 |
| Old complete cache | Integration | Existing valid cache | Open again offline | No download or rewrite occurs | R-002, AE-002 |

### U3. Validate supported agent settings

Done when missing or sequential option layout uses existing packing and any other explicit layout fails with a configuration error. Missing calibration containers still use the current defaults. An explicitly malformed temperature list or bucket container fails with the field named. Valid values preserve existing calibration and individual values follow upstream tolerant conversion and clamping. The configuration is read before creating a session in the local and default loaders. U2 owns the default loader edit and U3 exercises the result.

Files U3 may touch are loaded_runtime.dart and dedicated config and offline prediction tests. U3 may not edit library.dart, which U2 owns.

| Scenario | Category | Input | Action | Expected outcome | Covers |
|---|---|---|---|---|---|
| Supported settings | Happy path | Sequential or omitted layout, missing optional calibration or valid calibration | Load settings | The existing settings and defaults are available | R-003 |
| Unreadable settings | Error | Parallel layout, wrong-length temperature, or non-object bucket map | Open a bundle or cache | The error identifies the field and the native session is not opened | R-003, AE-003 |

## Interfaces and shared decisions

The public API remains stable. Runtime worker owns dependency sources and locks, artifact worker owns the loader, and config worker owns the parser. The parser keeps its return shape. Standard Dart streaming SHA-256 is available through the direct crypto dependency. The existing pinned artifacts and their hashes are the contract for fresh installs and repairs.

## Risks

| Risk | Mitigation | Trigger |
|---|---|---|
| Python output diverges under the newer engine | Run suite and available host fixture tests and record device evidence separately | A fixture changes its decision or a native session fails to open |
| Repair increases work on a partial cache | Verify by streaming only during an installation or repair | I/O or latency grows on the complete cache path |
| Apple runner pins are stale | Compare each tracked pin against the published Swift manifests and remote tag, then record whether Xcode ran | Pin or resolved revision diverges |

## Rollback

Revert the plugin constraint and matching Apple locks together to restore the previous plugin. Revert the download and parser units independently if needed. The default cache layout permits the previous implementation to open verified downloads. Preserve existing caches during rollback.

## Out of scope

MediaPipe and Vega adapters, provider changes, model training, downloading new weights, changes to Snake behavior, and packaging a checkpoint.

## Verification approach

Use the CI-pinned Flutter version for the repository check script. Rerun targeted tests with both valid and rejected artifacts and configs. Verify both pub resolutions and all tracked Swift pins. Record native host and device checks at their observed gate.
