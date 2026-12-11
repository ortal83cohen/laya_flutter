---
id: 0021-impl-review-01
title: Offline decision stack implementation review, round one
status: active
owner: unassigned
last_verified: 2026-12-11
applies_to: ["lib/src/**", "test/**", "pubspec.yaml", "**/Package.resolved"]
summary: Blind implementation review of dependency pins, checkpoint repair, offline loading and agent configuration.
---

# Implementation review — round 01

- Work item: 0021-decision-stack-alignment
- Reviewed artifact: Working tree product and test changes against `25a8742`, including both new test files
- Reviewer: Independent implementation validator
- Date: 2026-12-11

## Verdict

**PASS**

All four frozen criteria passed independent checks. The author-run repository gate also recorded all eight stages passing.

## Verification performed

### Pub and Swift resolutions

The root and example Pub lockfiles record plugin 1.10.0. The associated package configurations point to that release. Both published Swift manifests in the local Pub cache require the same repository at exactly 1.28.1. The checked-out tag resolves to the same commit as the separately generated SwiftPM lock.

```sh
rg -n '  flutter_onnxruntime:|version: "1.10.0"' pubspec.yaml pubspec.lock example/pubspec.lock
rg --no-filename 'exact: "1.28.1"' /Users/ortalcohen/.pub-cache/hosted/pub.dev/flutter_onnxruntime-1.10.0/{ios,macos}/flutter_onnxruntime/Package.swift
git -C /private/tmp/laya-swift-resolve.Ueak47/macos/flutter_onnxruntime/.build/checkouts/onnxruntime-swift-package-manager rev-parse 'refs/tags/1.28.1^{commit}'
```

Output excerpts (Swift manifest line text):

```text
pubspec.yaml:34:  flutter_onnxruntime: ^1.10.0
example/pubspec.lock:105:  flutter_onnxruntime:
example/pubspec.lock:112:    version: "1.10.0"
pubspec.lock:118:  flutter_onnxruntime:
pubspec.lock:125:    version: "1.10.0"
    .package(url: "https://github.com/masicai/onnxruntime-swift-package-manager", exact: "1.28.1")
    .package(url: "https://github.com/masicai/onnxruntime-swift-package-manager", exact: "1.28.1")
ac7ec08b13ad959a4c5817df0cfae26e4d9811ab
```

The comparison used the whole parsed Swift pin, including repository, version and revision. It exercised the previous six Swift pins and the previous plugin selection as negative controls.

```sh
python3 - <<'PY'
import json,subprocess
from pathlib import Path
expected=json.loads(Path('/private/tmp/laya-swift-resolve.Ueak47/macos/flutter_onnxruntime/Package.resolved').read_text())['pins'][0]
for f in subprocess.check_output(['git','ls-files','*Package.resolved'],text=True).splitlines():
    new=next(p for p in json.loads(Path(f).read_text())['pins'] if p['identity']==expected['identity'])
    old=next(p for p in json.loads(subprocess.check_output(['git','show','HEAD:'+f]))['pins'] if p['identity']==expected['identity'])
    print(f, new==expected, 'HEAD',old['state']['version'],old==expected)
    assert new==expected and old!=expected
for f in ['.dart_tool/package_config.json','example/.dart_tool/package_config.json']:
    p=next(x for x in json.loads(Path(f).read_text())['packages'] if x['name']=='flutter_onnxruntime')
    print(f,p['rootUri'].split('/')[-1])
    assert p['rootUri'].endswith('-1.10.0')
for src,data in [('HEAD',subprocess.check_output(['git','show','HEAD:.flutter-plugins-dependencies'])),('working tree',Path('.flutter-plugins-dependencies').read_bytes())]:
    v=next(p['path'].rstrip('/').split('-')[-1] for lst in json.loads(data)['plugins'].values() for p in lst if p['name']=='flutter_onnxruntime')
    ok=(1,10,0)<=tuple(map(int,v.split('.')))<(2,0,0)
    print(src,v,'meets ^1.10.0:',ok)
    assert ok==(src=='working tree')
PY
```

```text
example/ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved True HEAD 1.23.1 False
example/ios/Runner.xcworkspace/xcshareddata/swiftpm/Package.resolved True HEAD 1.23.1 False
example/macos/Runner.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved True HEAD 1.23.1 False
example/macos/Runner.xcworkspace/xcshareddata/swiftpm/Package.resolved True HEAD 1.23.1 False
macos/Runner.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved True HEAD 1.23.1 False
macos/Runner.xcworkspace/xcshareddata/swiftpm/Package.resolved True HEAD 1.23.1 False
.dart_tool/package_config.json flutter_onnxruntime-1.10.0
example/.dart_tool/package_config.json flutter_onnxruntime-1.10.0
HEAD 1.8.5 meets ^1.10.0: False
working tree 1.10.0 meets ^1.10.0: True
```

### Published artifact identities

I queried Hugging Face's trees at both commits. For Git LFS objects I used the published SHA-256 object ID. For ordinary Git blobs I hashed the response bytes from the pinned URL. The sizes and digests agreed with the production manifest at `lib/src/checkpoint_store.dart:89`.

```sh
python3 - <<'PY'
import hashlib,json,urllib.request
graph='cf9638b909883f21c274608cbbbf2a07b60e1631'
comp='adba930c04337bfac128ccf80f693e4c9af8ed55'
for repo,rev,folder,files in [('mariojcr/laya-onnx',graph,'multilingual',['laya-multilingual.onnx']),('convaiinnovations/laya-multilingual',comp,'tokenizer',['tokenizer.json','tokenizer_config.json']),('convaiinnovations/laya-multilingual',comp,'',['rl_agent_config.json'])]:
    tree=json.load(urllib.request.urlopen(f'https://huggingface.co/api/models/{repo}/tree/{rev}/{folder}',timeout=15))
    for name in files:
        path='/'.join(filter(None,[folder,name]))
        entry=next(x for x in tree if x['path']==path)
        sha=entry.get('lfs',{}).get('oid')
        if not sha:
            sha=hashlib.sha256(urllib.request.urlopen(f'https://huggingface.co/{repo}/resolve/{rev}/{path}',timeout=20).read()).hexdigest()
        print(rev,path,entry['size'],sha)
PY
```

```text
cf9638b909883f21c274608cbbbf2a07b60e1631 multilingual/laya-multilingual.onnx 1290466290 cd4dec3947fd659b7bd79bfb0b17ca7615c6ab43a381198c94fdd97665b08974
adba930c04337bfac128ccf80f693e4c9af8ed55 tokenizer/tokenizer.json 34363188 609d8f4c067cd3950f88594c5a802616cea245823836ef5848ee4fc40aab5b6f
adba930c04337bfac128ccf80f693e4c9af8ed55 tokenizer/tokenizer_config.json 502 424b69444bf7b5809dc2cd2e36d0bd71b8055124dd24274d6db3c655d38205e7
adba930c04337bfac128ccf80f693e4c9af8ed55 rl_agent_config.json 472 25061739243b617ad88d1219ba6f8a9c86c5881ca28df024fa2d9b3b2fcc30c6
```

### Focused Flutter tests

```sh
PATH=/Users/ortalcohen/fvm/versions/3.47.0/bin:$PATH flutter test --no-pub --reporter expanded test/checkpoint_store_test.dart test/checkpoint_download_test.dart test/agent_config_test.dart test/offline_predict_test.dart
```

Output excerpt:

```text
00:00 +29: /Users/ortalcohen/Documents/GitHub/laya_flutter/test/offline_predict_test.dart: local bundle reports missing files without opening a session
00:00 +30: /Users/ortalcohen/Documents/GitHub/laya_flutter/test/offline_predict_test.dart: local bundle rejects malformed companions before session open
00:00 +31: /Users/ortalcohen/Documents/GitHub/laya_flutter/test/offline_predict_test.dart: local bundle rejects invalid config before session open
00:00 +32: /Users/ortalcohen/Documents/GitHub/laya_flutter/test/offline_predict_test.dart: default cache rejects invalid config before session open
00:00 +33: /Users/ortalcohen/Documents/GitHub/laya_flutter/test/offline_predict_test.dart: local bundle uses its graph and rejects incompatible names
00:00 +34: /Users/ortalcohen/Documents/GitHub/laya_flutter/test/offline_predict_test.dart: real example uses the centralized local Snake bundle setting
00:00 +35: All tests passed!
```

## Per-criterion results

| Criterion | Result | Evidence | Negative case exercised |
|---|---|---|---|
| AC-001 | PASS | Both Pub configurations resolve 1.10.0 under `pubspec.yaml:34`. All six parsed pins match the generated Swift pin, including the tagged revision, illustrated at `example/ios/Runner.xcworkspace/xcshareddata/swiftpm/Package.resolved:8`. | Yes. The recorded 1.8.5 plugin fails the new range and all six previous 1.23.1 pins fail equality. |
| AC-002 | PASS | Hub data agrees with `lib/src/checkpoint_store.dart:89`. Fixtures exercise URL selection, validated publication and retry at `test/checkpoint_download_test.dart:65`. | Yes. A same-length altered transfer identifies the artifact and publishes nothing at line 85. Wrong-digest retained and host files are rejected at line 116. Interrupted repair leaves a complete-looking cache ineligible for warm reuse until its wrong-digest file is replaced at line 145. |
| AC-003 | PASS | The warm-cache fixture checks zero downloader calls, graph modification time and directory contents at `test/checkpoint_store_test.dart:95`. Local-bundle loading uses the explicit directory at `lib/src/library.dart:67`. | Yes. Empty companions trigger repair at `test/checkpoint_store_test.dart:119`. Missing and malformed local files fail without a session at `test/offline_predict_test.dart:108` and line 146. |
| AC-004 | PASS | Omitted fields and sequential configuration are exercised at `test/agent_config_test.dart:18` and line 28. Both loaders read configuration before session creation at `lib/src/library.dart:46` and line 107. | Yes. Invalid layouts, array lengths and calibration container types raise field-specific errors at `test/agent_config_test.dart:85`. Both loader paths assert zero session opens and zero downloader calls at `test/offline_predict_test.dart:190`. |

### Supplementary author-run repository gate

The author ran `bash tools/check.sh` on the pinned SDK. I extracted its stage results from the supplied log. The independent Flutter run above covers the four focused suites. Physical-device parity and native inference performance are [UNVERIFIED] in this review. [Full repository checks](../verification.md#full-repository-checks)

```sh
rg -o 'Stage [1-8] passed:[^\r\n]*' /private/tmp/laya-alignment-final-check.log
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

None.

## Recurrence check

- Previous round: None, first round
- Recurring findings: None
- Oscillating: No

## Routing

No blockers to route.
