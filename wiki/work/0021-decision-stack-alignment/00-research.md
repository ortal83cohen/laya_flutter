# Research: Offline decision stack alignment

## Question

Which upstream changes improve this library's reproducibility and supported runtime while preserving the offline typed decisions and the Snake example's model contract?

## Answer

Raise the minimum `flutter_onnxruntime` release to 1.10.0, freeze the known model artifacts and adopt targeted load-time config validation from Python. Keep MediaPipe as a candidate for testing against the multilingual default. The separate Snake fine-tune needs its existing verification loop first.

## Findings

### Native runtime

The published 1.10.0 archive keeps the existing Dart API and relaxes UI-thread usage on Windows and Linux while fixing desktop binary downloads and leaks. The plugin supports the repository's declared Dart and Flutter floors. The Apple manifests require `onnxruntime-swift-package-manager` 1.28.1. Public Git tag metadata returned peeled commit `ac7ec08b13ad959a4c5817df0cfae26e4d9811ab`. Xcode is unavailable locally. [Runtime research](research/runtime.md) · [Swift release](https://github.com/masicai/onnxruntime-swift-package-manager/releases/tag/1.28.1)

### Reproducible model provenance and config validation

The graph and official companions can be pinned without choosing a different model. On 2026-12-11, Hugging Face validated both revision headers and the large-file sizes and SHA-256 values through `x-linked-size` and `x-linked-etag`. The two small config files were downloaded and hashed. The published file data matches the reference cache. The existing cache-path behavior and Python's current load semantics are covered in the dedicated stream. [Graph revision](https://huggingface.co/mariojcr/laya-onnx/tree/cf9638b909883f21c274608cbbbf2a07b60e1631/multilingual) · [Companion revision](https://huggingface.co/convaiinnovations/laya-multilingual/tree/adba930c04337bfac128ccf80f693e4c9af8ed55) · [Config and provenance research](research/parity.md)

| Artifact | Verified SHA-256 |
|---|---|
| `laya-multilingual.onnx` | `cd4dec3947fd659b7bd79bfb0b17ca7615c6ab43a381198c94fdd97665b08974` |
| `tokenizer/tokenizer.json` | `609d8f4c067cd3950f88594c5a802616cea245823836ef5848ee4fc40aab5b6f` |
| `tokenizer/tokenizer_config.json` | `424b69444bf7b5809dc2cd2e36d0bd71b8055124dd24274d6db3c655d38205e7` |
| `rl_agent_config.json` | `25061739243b617ad88d1219ba6f8a9c86c5881ca28df024fa2d9b3b2fcc30c6` |

### MediaPipe

Google ships a smaller Laya Decision Maker bundle with different packing and token limits. The published bundle is different from the tuned Snake model, and browser support for Flutter requires hardware WebGPU. The default should change only after paired decision and offline checks on the target devices establish compatibility and a measurable gain. [MediaPipe research](research/mediapipe.md)

## Options considered

| Option | Cost | Decision |
|---|---|---|
| Maintain ONNX and refresh dependencies, provenance and configuration checks | Bounded code and verification | Chosen for compatibility with the current checkpoint and API |
| Adopt MediaPipe as the default | New dependency, packing, provisioning, platform and benchmark work | Deferred until device measurements justify it |
| Move to Vega | A model and runtime change requiring new quality evidence | Deferred. The upstream Python release keeps the classic English encoder as the default agent. [Laya release notes](https://github.com/NandhaKishorM/laya#whats-new-in-060) |

## Constraints discovered

- The existing [product goal](../../product/GOAL.md) requires offline decisions and parity with Python Laya for the same checkpoint.
- Frozen parity inputs are two string-state examples. The custom Snake model's loaded behavior and 40×40 gameplay remain [UNVERIFIED]. [Parity fixtures](../../../test/fixtures/parity_fixtures.json) · [Snake model evaluation](../../product/snake-model-adaptation.md)
- The dependency suite uses Flutter 3.47.0. All eight stages passed before the change with that version. The installed default Flutter 3.50.0 development checkout reports three Material deprecation infos existing before the slice. [CI config](../../../.github/workflows/checks.yml) · [Baseline stage output](validation/research-review-01.md#verification-performed)

## Unresolved

- [UNRESOLVED: Native compatibility and real host parity with the updated runtime on each supported device or Xcode host.]
- [UNRESOLVED: Same-checkpoint MediaPipe packaging, multilingual decision parity and paired device performance.]
- [UNRESOLVED: Tuned Snake export, Python and Flutter comparison and real play on the 40×40 board.]
- [UNRESOLVED: Python parity for structured map input and option-order sensitivity outside the frozen fixture set.]

## Sources

The three linked research streams contain primary references and were consulted on 2026-12-11. The Swift tag was verified with `git ls-remote` and the model metadata with HTTPS HEAD and SHA-256 on that date.
