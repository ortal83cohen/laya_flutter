# Product contract: Offline decision stack alignment

## Advances

SC-002 and SC-004 in the [product goal](../../product/GOAL.md).

## Actors

| ID | Actor | Need |
|---|---|---|
| A-001 | Flutter app developer | Install or repair the default offline checkpoint reliably. |
| A-002 | Local bundle author | Identify unusable model settings before inference. |
| A-003 | Maintainer | Test an updated ONNX runtime through the existing library and example. |

## Requirements

| ID | Requirement |
|---|---|
| R-001 | Default checkpoint installation or repair fetches four artifacts at fixed, verified revisions. Newly fetched artifacts and files adopted during repair must match the published content before they are used. A failed transfer can be retried. |
| R-002 | An existing complete, valid default cache opens offline without redownloading or rewriting files. Custom local bundles continue to use their own files offline. |
| R-003 | Unsupported option layouts and corrupt calibration containers are reported at load. Missing optional settings and supported calibrations retain their existing interpretation. |
| R-004 | The library and example resolve ONNX Runtime through `flutter_onnxruntime` 1.10.0 or a compatible 1.x release. Checked-in Apple pins match the minimum plugin release's exact native dependency. |

## Flows

| ID | Flow | Covers |
|---|---|---|
| F-001 | Open an incomplete cache, acquire or reuse verified files, then open the model locally. | R-001, R-002 |
| F-002 | Open a local bundle and validate its options and calibration before native session creation. | R-002, R-003 |
| F-003 | Resolve the updated plugin through the normal Flutter entry points. | R-004 |

## Acceptance examples

| ID | Example | Covers |
|---|---|---|
| AE-001 | A truncated or altered transfer fails with the file named and no unverified artifact promoted into the cache. A valid retry succeeds. | R-001 |
| AE-002 | An offline second open reuses the established cache and makes no download call. | R-002 |
| AE-003 | A bundle with a parallel option layout or a wrong-length temperature list fails before opening a native session. A sequential bundle with optional fields missing still loads. | R-003 |
| AE-004 | Dependency resolution selects at least 1.10.0 for the library and example. The old Apple pin is absent from the tracked project locks. | R-004 |

## Boundaries

The existing typed API, runtime family, and Snake model and move semantics govern this slice. MediaPipe evaluation and device-specific quality or performance measurements are follow-up work. Old complete caches remain supported through their existing warm path.

## Assumptions

The verified hashes for the pinned files match the existing reference cache. The upgrade retains the supported Flutter and Dart floors.

## Resolve before planning

None.
