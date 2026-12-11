# Verification: Offline decision stack alignment

## Full repository checks

The CI-pinned Flutter 3.47.0 suite returned exit code 0. Absolute checkout paths in the output below use `<repo>`. Terminal padding is trimmed.

```sh
PATH="/path/to/flutter-3.47.0/bin:$PATH" bash tools/check.sh
```

<details>
<summary>Full command output</summary>

```text
Preflight: flutter and dart found
lint_wiki: clean (0 warning(s)).
Stage 1 passed: wiki lint
Resolving dependencies...
Downloading packages...
  code_assets 2.1.0 (2.2.0 available)
  crypto 3.0.7 (3.0.8 available)
  hf_tokenizers 1.2.2 (1.2.3 available)
  jni 1.0.3 (1.2.1 available)
  jni_flutter 1.0.3 (1.1.0 available)
  material_color_utilities 0.13.0 (0.13.1 available)
  objective_c 9.6.0 (9.6.4 available)
  sync_http 0.3.1 (0.3.2 available)
  test_api 0.7.12 (0.7.16 available)
  vm_service 15.3.0 (15.4.0 available)
  web 1.1.1 (1.1.2 available)
Got dependencies!
11 packages have newer versions incompatible with dependency constraints.
Try `flutter pub outdated` for more information.
Resolving dependencies in `./example`...
Downloading packages...
Got dependencies in `./example`.
Resolving dependencies...
Downloading packages...
  code_assets 2.1.0 (2.2.0 available)
  crypto 3.0.7 (3.0.8 available)
! hf_tokenizers 0.0.0 from path third_party/hf_tokenizers (overridden)
  jni 1.0.3 (1.2.1 available)
  jni_flutter 1.0.3 (1.1.0 available)
  material_color_utilities 0.13.0 (0.13.1 available)
  objective_c 9.6.0 (9.6.4 available)
  test_api 0.7.12 (0.7.16 available)
  vm_service 15.3.0 (15.4.0 available)
  web 1.1.1 (1.1.2 available)
Got dependencies!
9 packages have newer versions incompatible with dependency constraints.
Try `flutter pub outdated` for more information.
Stage 2 passed: dependencies
Formatted 27 files (0 changed) in 0.12 seconds.
Stage 3 passed: format
Analyzing laya_flutter...
No issues found!
Analyzing example...
No issues found!
Stage 4 passed: analysis
00:00 +0: loading <repo>/test/answers_test.dart
00:00 +0: <repo>/test/offline_predict_test.dart: empty question list throws and does not invent answers
00:00 +1: <repo>/test/offline_predict_test.dart: empty question list throws and does not invent answers
00:00 +2: <repo>/test/offline_predict_test.dart: empty question list throws and does not invent answers
00:00 +3: <repo>/test/answers_test.dart: wrong temperature disagrees with reference temperature score level
00:00 +4: <repo>/test/answers_test.dart: wrong temperature disagrees with reference temperature score level
00:00 +5: <repo>/test/offline_predict_test.dart: missing local checkpoint fails without calling remote inference
00:00 +6: <repo>/test/offline_predict_test.dart: missing local checkpoint fails without calling remote inference
00:00 +7: <repo>/test/offline_predict_test.dart: missing local checkpoint fails without calling remote inference
00:00 +8: <repo>/test/offline_predict_test.dart: missing local checkpoint fails without calling remote inference
00:00 +9: <repo>/test/checkpoint_store_test.dart: required artifact list excludes model.safetensors
00:00 +10: <repo>/test/checkpoint_store_test.dart: required artifact list excludes model.safetensors
00:00 +11: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +12: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +13: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +14: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +15: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +16: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +17: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +18: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +19: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +20: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +21: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +22: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +23: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +24: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +25: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +26: <repo>/test/offline_predict_test.dart: complete cache with disabled network does not invoke the downloader
00:00 +27: <repo>/test/agent_config_test.dart: rejects {"temperature":[1,1,1,1]} with a field-specific error
00:00 +28: <repo>/test/agent_config_test.dart: rejects {"temperature":[1,1,1,1]} with a field-specific error
00:00 +29: <repo>/test/offline_predict_test.dart: local bundle rejects malformed companions before session open
00:00 +30: <repo>/test/offline_predict_test.dart: local bundle rejects malformed companions before session open
00:00 +31: <repo>/test/offline_predict_test.dart: local bundle rejects malformed companions before session open
00:00 +32: <repo>/test/offline_predict_test.dart: local bundle rejects malformed companions before session open
00:00 +33: <repo>/test/agent_config_test.dart: rejects {"temperature_by_options":1} with a field-specific error
00:00 +34: <repo>/test/offline_predict_test.dart: local bundle rejects invalid config before session open
00:00 +35: <repo>/test/offline_predict_test.dart: local bundle rejects invalid config before session open
00:00 +36: <repo>/test/offline_predict_test.dart: default cache rejects invalid config before session open
00:00 +37: <repo>/test/offline_predict_test.dart: local bundle uses its graph and rejects incompatible names
00:00 +38: <repo>/test/offline_predict_test.dart: real example uses the centralized local Snake bundle setting
00:00 +39: <repo>/test/checkpoint_download_test.dart: requests the pinned revisions and publishes verified files
00:00 +40: <repo>/test/checkpoint_download_test.dart: altered bytes fail before publication, then a valid retry succeeds
00:00 +41: <repo>/test/pub_discovery_test.dart: pub.dev listing names Jev and uses the discovery topics
00:00 +42: <repo>/test/checkpoint_download_test.dart: repair verifies retained content and bypasses a wrong-digest host copy
00:00 +43: <repo>/test/checkpoint_download_test.dart: an interrupted repair cannot turn a complete-looking cache into a warm hit
00:00 +44: <repo>/test/checkpoint_download_test.dart: concurrent attempts share one installation of the same cache
00:00 +45: All tests passed!
00:00 +0: loading <repo>/example/test/widget_test.dart
00:00 +0: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +1: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +2: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +3: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +4: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +5: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +6: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +7: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +8: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +9: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +10: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +11: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +12: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +13: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +14: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +15: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +16: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +17: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +18: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +19: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +20: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +21: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +22: <repo>/example/test/widget_test.dart: autostart without bundle shows actionable setup guidance
00:00 +23: <repo>/example/test/snake_screen_test.dart: after wall death screen new-runs and continues steps without open
00:00 +24: <repo>/example/test/snake_screen_test.dart: after wall death screen new-runs and continues steps without open
00:00 +25: <repo>/example/test/snake_screen_test.dart: after wall death screen new-runs and continues steps without open
00:00 +26: <repo>/example/test/snake_screen_test.dart: after wall death screen new-runs and continues steps without open
build-marker 0016 snake_choice {"heading":"east","head":{"col":20,"row":20},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":15,"progressAfter":14,"progressDelta":1,"recentChoices":[],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: right | length: 3 | food: 11 up, 4 left | up: free, room 1599 open, tail yes | down: free, room 1599 open, tail yes | left: body | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":19},"validation":"accepted","reason":null,"repeatedTurn":false,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":19},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":14,"progressAfter":13,"progressDelta":1,"recentChoices":["up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 10 up, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":18},"validation":"accepted","reason":null,"repeatedTurn":false,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":18},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":13,"progressAfter":12,"progressDelta":1,"recentChoices":["up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 9 up, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":17},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":17},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":12,"progressAfter":11,"progressDelta":1,"recentChoices":["up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 8 up, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":16},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":16},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":11,"progressAfter":10,"progressDelta":1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 7 up, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":15},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":15},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":10,"progressAfter":9,"progressDelta":1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 6 up, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":14},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":14},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":9,"progressAfter":8,"progressDelta":1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 5 up, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":13},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":13},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":8,"progressAfter":7,"progressDelta":1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 4 up, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":12},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":12},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":7,"progressAfter":6,"progressDelta":1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 3 up, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":11},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":11},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":6,"progressAfter":5,"progressDelta":1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 2 up, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":10},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":10},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":5,"progressAfter":4,"progressDelta":1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 1 up, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":9},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":9},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":4,"progressAfter":5,"progressDelta":-1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":8},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":8},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":5,"progressAfter":6,"progressDelta":-1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 1 down, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":7},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":7},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":6,"progressAfter":7,"progressDelta":-1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 2 down, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":6},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":6},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":7,"progressAfter":8,"progressDelta":-1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 3 down, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":5},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":5},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":8,"progressAfter":9,"progressDelta":-1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 4 down, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":4},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":4},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":9,"progressAfter":10,"progressDelta":-1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 5 down, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":3},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":3},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":10,"progressAfter":11,"progressDelta":-1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 6 down, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":2},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":2},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":11,"progressAfter":12,"progressDelta":-1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 7 down, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":1},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":1},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":12,"progressAfter":13,"progressDelta":-1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 8 down, 4 left | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":0},"validation":"accepted","reason":null,"repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":0},"food":{"col":16,"row":9},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":13,"progressAfter":14,"progressDelta":-1,"recentChoices":["up","up","up","up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 9 down, 4 left | up: wall | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":-1},"validation":"wallCollision","reason":"wallCollision","repeatedTurn":true,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"east","head":{"col":20,"row":20},"food":{"col":35,"row":20},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":15,"progressAfter":16,"progressDelta":-1,"recentChoices":[],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: right | length: 3 | food: 15 right | up: free, room 1599 open, tail yes | down: free, room 1599 open, tail yes | left: body | right: free, room 1599 open, tail yes","modelChoice":"up","attemptedCell":{"col":20,"row":19},"validation":"accepted","reason":null,"repeatedTurn":false,"probabilities":{"up":1.0,"down":0.0,"left":0.0,"right":0.0},"confidence":1.0}
build-marker 0016 snake_choice {"heading":"north","head":{"col":20,"row":19},"food":{"col":35,"row":20},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":16,"progressAfter":null,"progressDelta":null,"recentChoices":["up"],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: up | length: 3 | food: 1 down, 15 right | up: free, room 1599 open, tail yes | down: body | left: free, room 1599 open, tail yes | right: free, room 1599 open, tail yes","modelChoice":null,"attemptedCell":null,"validation":"predictFailure","reason":"predictFailure","repeatedTurn":false,"probabilities":null,"confidence":null}
00:01 +27: <repo>/example/test/snake_screen_test.dart: predict failure does not start a new run
build-marker 0016 snake_choice {"heading":"east","head":{"col":20,"row":20},"food":{"col":24,"row":28},"goal":"Reach food while avoiding walls and body.","progressMetric":"Manhattan distance to food","progressBefore":12,"progressAfter":null,"progressDelta":null,"recentChoices":[],"instructions":"Which direction should the snake move next to reach the food safely?","options":{"up":"move up","down":"move down","left":"move left","right":"move right"},"state":"heading: right | length: 3 | food: 8 down, 4 right | up: free, room 1599 open, tail yes | down: free, room 1599 open, tail yes | left: body | right: free, room 1599 open, tail yes","modelChoice":null,"attemptedCell":null,"validation":"predictFailure","reason":"predictFailure","repeatedTurn":false,"probabilities":null,"confidence":null}
00:01 +28: <repo>/example/test/snake_screen_test.dart: single await-gated loop: _runSteps started once from dependencies
00:01 +29: All tests passed!
Stage 5 passed: tests
Compiling lib/main.dart for the Web...
Wasm dry run succeeded. Consider building and testing your application with the `--wasm` flag. See docs for more info: https://docs.flutter.dev/platform-integration/web/wasm
Use --no-wasm-dry-run to disable these warnings.
Expected to find fonts for (MaterialIcons, packages/cupertino_icons/CupertinoIcons), but found (MaterialIcons). This usually means you are referring to font families in an IconData class but not including them in the assets section of your pubspec.yaml, are missing the package that would include them, or are missing "uses-material-design: true".
Font asset "MaterialIcons-Regular.otf" was tree-shaken, reducing it from 1645184 to 7736 bytes (99.5% reduction). Tree-shaking can be disabled by providing the --no-tree-shake-icons flag when building your app.
Compiling lib/main.dart for the Web...                             19.3s
✓ Built build/web
Stage 6 passed: build
Running bump_patch_version.sh tests...
PASS: valid-patch
PASS: valid-minor-untouched
PASS: valid-leading-blank
PASS: reject-prerelease
PASS: reject-two-components
PASS: reject-no-changelog-title
PASS: reject-missing-changelog
PASS: reject-missing-pubspec
PASS: reject-changelog-ahead
PASS: real-repo-test
PASS: occupied-empty-plus-one
PASS: occupied-skip-next
PASS: occupied-skip-next-negative-unset
PASS: occupied-consecutive
PASS: occupied-consecutive-negative-only-next
PASS: occupied-later-not-next
PASS: occupied-later-and-next
PASS: occupied-cap-exceeded
PASS: occupied-cap-boundary
PASS: occupied-malformed-two-component
PASS: occupied-malformed-prerelease
PASS: occupied-malformed-non-numeric
PASS: occupied-malformed-negative-well-formed
PASS: occupied-chosen-heading
PASS: occupied-chosen-heading-negative
PASS: occupied-intermediate-heading
PASS: occupied-intermediate-heading-negative
PASS: occupied-parent-env-unset
PASS: occupied-no-network-no-git
PASS: unreleased-missing
PASS: unreleased-missing-negative
PASS: unreleased-heading-only
PASS: unreleased-heading-only-negative
PASS: unreleased-subsection-only
PASS: unreleased-subsection-only-negative
PASS: unreleased-mid-file-wrapped
PASS: unreleased-second-run-empty
PASS: unreleased-numbered-scratch-diff
PASS: unreleased-wrapped-no-invented-wrap
PASS: unreleased-duplicate-heading
PASS: unreleased-checksum-scratch
PASS: unreleased-duplicate-negative-single
PASS: unreleased-heading-disagreement-untouched
PASS: unreleased-line-number-fail-on-wrapped
PASS: unreleased-lookalike-dated
PASS: unreleased-lookalike-bracketed
PASS: unreleased-lookalike-lowercase
PASS: unreleased-lookalike-negative-exact
PASS: unreleased-mid-file-negative-under-numbered
PASS: unreleased-occupied-populated
PASS: unreleased-occupied-populated-negative-unset
PASS: unreleased-orphan-only
PASS: unreleased-orphan-negative-as-wrap
All tests passed
Stage 7 passed: version bump test
Running occupied_pubdev_versions.py tests...
PASS: valid-list
PASS: valid-list-stdin
PASS: retracted
PASS: retracted-removed
PASS: empty-versions
PASS: missing-versions
PASS: invalid-json
PASS: versions-object
PASS: latest-not-complete
PASS: latest-only
PASS: mixed-prerelease
PASS: no-network-no-git
All tests passed
Stage 8 passed: occupied pub.dev versions test
```

</details>

## Apple dependency resolution

`swift package resolve` used the published 1.10.0 plugin's macOS manifest in a temporary directory, outside the Flutter project. It selected the exact pin now in all six tracked locks and fetched the runtime artifact.

```text
Working copy of https://github.com/masicai/onnxruntime-swift-package-manager resolved at 1.28.1
Downloaded https://github.com/masicai/onnxruntime-swift-package-manager/releases/download/1.28.0/onnxruntime-libs-1.28.0.zip (7.82s)
        "revision" : "ac7ec08b13ad959a4c5817df0cfae26e4d9811ab",
        "version" : "1.28.1"
  "version" : 2
```

`xcodebuild -version` returned the following. App builds and host fixture inference on Apple remain [UNVERIFIED].

```text
xcode-select: error: tool 'xcodebuild' requires Xcode, but active developer directory '/Library/Developer/CommandLineTools' is a command line tools instance
```

## Example debugging smoke check

`flutter run --no-pub -d chrome` launched `example/lib/main.dart` on headless Chrome with Flutter 3.47.0. Hot reload returned the following.

```text
Performing hot reload...                                           124ms
Reloaded application in 125ms.
```

A preceding hot restart completed with `Restarted application in 389ms.` after a Flutter scheduler assertion, `Trying to render a disposed EngineFlutterView.` The successful reload checks compilation and debug attachment. Native model inference, real Snake gameplay and mobile performance remain [UNVERIFIED].

## Live checkpoint repair smoke check

A temporary Dart script used the real checkpoint installer in an empty scratch cache seeded only with a symlink to the existing verified ONNX graph. Its HTTP client allowed only the official companion repository. The installer validated the existing graph and fetched the tokenizer and both configs. A second cache-open attempt used a downloader that would throw if called. The script exited 0 and removed the temporary cache.

```text
Fetching tokenizer.json at adba930c04337bfac128ccf80f693e4c9af8ed55
Fetching tokenizer_config.json at adba930c04337bfac128ccf80f693e4c9af8ed55
Fetching rl_agent_config.json at adba930c04337bfac128ccf80f693e4c9af8ed55
Verified cached graph and three live companion downloads
Warm cache complete without invoking downloader
Temporary companion cache removed after exit 0
```

## Pre-change Chrome comparison

An isolated archive of the pre-change project ran on headless Chrome with Flutter 3.47.0 and `flutter_onnxruntime 1.8.5`. The same hot-restart assertion reproduced. The comparison process was closed after the observation.

```text
! flutter_onnxruntime 1.8.5 (overridden in ./pubspec_overrides.yaml) (1.10.0 available)
"Trying to render a disposed EngineFlutterView."
Restarted application in 258ms.
```
