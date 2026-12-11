# Research review — round 01

- Work item: 0021-decision-stack-alignment
- Reviewed artifacts: `00-research.md`, `research/runtime.md`, `research/parity.md`, `research/mediapipe.md`
- Reviewer: independent research validator
- Date: 2026-12-11

## Verdict

**PASS**

The four model fingerprints, native dependency revision and upstream config behavior support the bounded upgrade. The research identifies the device measurements and same-checkpoint comparisons still needed for a MediaPipe decision.

## Verification performed

Read-only queries on the pinned Hugging Face large files returned the following headers.

```sh
curl -fsSI https://huggingface.co/mariojcr/laya-onnx/resolve/cf9638b909883f21c274608cbbbf2a07b60e1631/multilingual/laya-multilingual.onnx | rg -i '^(x-repo-commit|x-linked-size|x-linked-etag):'
curl -fsSI https://huggingface.co/convaiinnovations/laya-multilingual/resolve/adba930c04337bfac128ccf80f693e4c9af8ed55/tokenizer/tokenizer.json | rg -i '^(x-repo-commit|x-linked-size|x-linked-etag):'
```

```text
x-repo-commit: cf9638b909883f21c274608cbbbf2a07b60e1631
x-linked-size: 1290466290
x-linked-etag: "cd4dec3947fd659b7bd79bfb0b17ca7615c6ab43a381198c94fdd97665b08974"
x-repo-commit: adba930c04337bfac128ccf80f693e4c9af8ed55
x-linked-size: 34363188
x-linked-etag: "609d8f4c067cd3950f88594c5a802616cea245823836ef5848ee4fc40aab5b6f"
```

Independent hashes of the pinned small files and local cache agreed.

```sh
set -o pipefail
for name in tokenizer/tokenizer_config.json rl_agent_config.json; do
  curl -fsSL "https://huggingface.co/convaiinnovations/laya-multilingual/resolve/adba930c04337bfac128ccf80f693e4c9af8ed55/$name" | shasum -a 256 || exit 1
done
shasum -a 256 ~/.cache/laya_flutter/{laya-multilingual.onnx,rl_agent_config.json,tokenizer.json,tokenizer_config.json}
```

```text
424b69444bf7b5809dc2cd2e36d0bd71b8055124dd24274d6db3c655d38205e7  -
25061739243b617ad88d1219ba6f8a9c86c5881ca28df024fa2d9b3b2fcc30c6  -
cd4dec3947fd659b7bd79bfb0b17ca7615c6ab43a381198c94fdd97665b08974  /Users/ortalcohen/.cache/laya_flutter/laya-multilingual.onnx
25061739243b617ad88d1219ba6f8a9c86c5881ca28df024fa2d9b3b2fcc30c6  /Users/ortalcohen/.cache/laya_flutter/rl_agent_config.json
609d8f4c067cd3950f88594c5a802616cea245823836ef5848ee4fc40aab5b6f  /Users/ortalcohen/.cache/laya_flutter/tokenizer.json
424b69444bf7b5809dc2cd2e36d0bd71b8055124dd24274d6db3c655d38205e7  /Users/ortalcohen/.cache/laya_flutter/tokenizer_config.json
```

The packaged iOS and macOS manifests specify the same exact tag. The upstream tag resolves to the reported commit.

```sh
tar -xOf /private/tmp/laya-research-flutter-onnxruntime-1.10.0.tar.gz ios/flutter_onnxruntime/Package.swift macos/flutter_onnxruntime/Package.swift | rg 'exact:|platforms:'
git ls-remote https://github.com/masicai/onnxruntime-swift-package-manager.git 'refs/tags/1.28.1*'
```

```text
  platforms: [
    .package(url: "https://github.com/masicai/onnxruntime-swift-package-manager", exact: "1.28.1")
  platforms: [
    .package(url: "https://github.com/masicai/onnxruntime-swift-package-manager", exact: "1.28.1")
ce64e7680aa640494b671a05a86e16aaaf698919	refs/tags/1.28.1
ac7ec08b13ad959a4c5817df0cfae26e4d9811ab	refs/tags/1.28.1^{}
```

The published changelog distinguishes the 1.9.1 SwiftPM fix from the 1.10.0 Linux and Windows fixes. The Python release attestation names the commit used by the research. Its ONNX loader rejects malformed temperature vectors and looks up the option layout before constructing a session. Its temperature helper handles invalid scalar values. [Plugin changelog](https://pub.dev/packages/flutter_onnxruntime/changelog) · [PyPI release provenance](https://pypi.org/project/laya/0.6.0/) · [Pinned ONNX loader](https://github.com/NandhaKishorM/laya/blob/a3f64e75e727179cb1ea330ccc73d1ce7325c174/laya/onnx_agent.py) · [Pinned helpers](https://github.com/NandhaKishorM/laya/blob/a3f64e75e727179cb1ea330ccc73d1ce7325c174/laya/common.py)

The MediaPipe publisher documents 256- and 512-token FP16 bundles. The Flutter wrapper documents the browser hardware WebGPU requirement. The standalone LiteRT option also has published device benchmarks. Its measurements use its own test workload, leaving the same-checkpoint Flutter comparison open as recorded. [Model card](https://huggingface.co/litert-community/MediaPipe-DecisionMaker-Laya) · [Flutter platform matrix](https://pub.dev/packages/mediapipe_decision/versions/0.6.0) · [Standalone LiteRT card](https://huggingface.co/litert-community/Laya-Multilingual-LiteRT)

I inspected the existing baseline log directly. This checks the recorded historical result. No build was run for this research review.

```sh
rg 'Stage [1-8] passed' /private/tmp/laya-alignment-baseline-ci.log
```

```text
Stage 1 passed: wiki lint
Stage 2 passed: dependencies
Stage 3 passed: format
Stage 4 passed: analysis
Stage 5 passed: tests
Stage 6 passed: build
Stage 7 passed: version bump test
Stage 8 passed: occupied pub.dev versions test
```

## Findings

### F-001 — The baseline result links only to CI configuration

- Severity: NIT
- Location: `wiki/work/0021-decision-stack-alignment/00-research.md:44`
- Criterion affected: none
- Observation: The linked workflow records Flutter 3.47.0. The evidence of eight completed stages is in the local baseline log, reproduced above.
- Why it matters: A reader following the original citation can verify the SDK selection but cannot inspect the result of that run from the cited workflow.

## Recurrence check

- Previous round: none — first round
- Recurring findings: none
- Oscillating: no

## Routing

| Finding | Belongs to phase |
|---------|------------------|
| F-001 | Research |
