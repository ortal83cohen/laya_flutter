---
id: offline-multilingual-onnx
title: Offline multilingual ONNX constraints
status: active
owner: unassigned
last_verified: 2026-12-11
applies_to: ["lib/**", "integration_test/**", "macos/**", "test/**"]
summary: Host harness, sandbox, and graph-provenance constraints for offline multilingual Laya ONNX that a casual read of the public API does not reveal.
---

# Offline multilingual ONNX constraints

Facts that stay true after the 0002-offline-predict slice and that an agent will miss if it only
skims the public entry types.

## Host session proof

VM `flutter test` does not register `flutter_onnxruntime`. A session-open proof must use
`integration_test` on macOS (`flutter test integration_test/... -d macos`). The VM suite may still
assert cache layout, decode shaping, and fixture metadata without opening a native session.

## macOS sandbox and the host cache

The macOS debug runner keeps the app sandbox. Reading a graph under `$HOME/.cache/laya_flutter/`
fails with session-creation errno 1 until `macos/Runner/DebugProfile.entitlements` grants a
read-only absolute-path exception for that directory. Release entitlements stay unchanged. Callers
that keep weights only inside the app-writable cache avoid this exception; host probes that reuse
the developer cache need it.

## Graph provenance

The accepted runtime graph is the community multilingual ONNX (`mariojcr/laya-onnx` →
`multilingual/laya-multilingual.onnx`) whose input and output names match the upstream ONNX agent
contract. Official Hub `convaiinnovations/laya-multilingual` publishes safetensors, not that ONNX
file; companions (tokenizer and agent config) still come from the official checkpoint id. The
preferred producer for a replacement graph is upstream `scripts/export_onnx.py`; a community file is
acceptable only when it keeps that same I/O contract and cited logit-parity evidence.

Built-in installs and repairs fetch immutable revision URLs, stream bytes to staging, and verify
expected length and SHA-256 before publication. Retained files and host-cache graph candidates are
also checked against their expected fingerprints during repair. The warm-cache shortcut checks the
legacy completeness contract (graph length, nonempty companions, and no repair marker) and does not
rehash every file or call the downloader.

| Artifact | Pinned URL | SHA-256 |
|---|---|---|
| `laya-multilingual.onnx` | [Graph at revision `cf9638b909883f21c274608cbbbf2a07b60e1631`](https://huggingface.co/mariojcr/laya-onnx/resolve/cf9638b909883f21c274608cbbbf2a07b60e1631/multilingual/laya-multilingual.onnx) | `cd4dec3947fd659b7bd79bfb0b17ca7615c6ab43a381198c94fdd97665b08974` |
| `tokenizer.json` | [Companion at revision `adba930c04337bfac128ccf80f693e4c9af8ed55`](https://huggingface.co/convaiinnovations/laya-multilingual/resolve/adba930c04337bfac128ccf80f693e4c9af8ed55/tokenizer/tokenizer.json) | `609d8f4c067cd3950f88594c5a802616cea245823836ef5848ee4fc40aab5b6f` |
| `tokenizer_config.json` | [Companion at revision `adba930c04337bfac128ccf80f693e4c9af8ed55`](https://huggingface.co/convaiinnovations/laya-multilingual/resolve/adba930c04337bfac128ccf80f693e4c9af8ed55/tokenizer/tokenizer_config.json) | `424b69444bf7b5809dc2cd2e36d0bd71b8055124dd24274d6db3c655d38205e7` |
| `rl_agent_config.json` | [Companion at revision `adba930c04337bfac128ccf80f693e4c9af8ed55`](https://huggingface.co/convaiinnovations/laya-multilingual/resolve/adba930c04337bfac128ccf80f693e4c9af8ed55/rl_agent_config.json) | `25061739243b617ad88d1219ba6f8a9c86c5881ca28df024fa2d9b3b2fcc30c6` |

## Current runtime and config guarantees

The dependency floor is `flutter_onnxruntime` 1.10.0 (`^1.10.0`). This preserves the Dart API used
by Laya and incorporates the documented desktop download, threading, and native memory fixes.

Both default-cache and caller-owned local-bundle opens parse and validate `rl_agent_config.json`
before creating a native session. Omitted supported fields retain their defaults. Unsupported option
layouts and malformed temperature arrays and option-temperature maps fail with field-specific errors.
Caller-owned bundles use their own graph, tokenizer, and settings. Numerical parity with Python Laya
0.6.0 remains [UNVERIFIED], including on the frozen fixture set.

## Deliberate omissions in this slice

Android and iOS device launches, Router and multi-checkpoint lifecycle, English or typed-decisions
downloads, presets, batch or long predict, quantization, and end-to-end device argmax claims remain
out of scope for the offline-predict slice. Host fixture parity is the quality bar that exists
today. The full repository check passed on Flutter 3.47.0, and focused host-side tests exercise the
cache and validation paths. Native iOS/macOS builds and device inference/parity on Android or Apple
hardware remain [UNVERIFIED]. SwiftPM resolved the package and downloaded its runtime artifact. An
Apple app build requires Xcode, which was unavailable. Browser inference remains [UNVERIFIED].
MediaPipe Decision Maker remains a candidate for same-checkpoint parity, offline restart, and paired
device measurements. The [Classic Snake contract](classic-snake-example.md) covers gameplay.
