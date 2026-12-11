import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:laya_flutter/src/loaded_runtime.dart';

void main() {
  late File config;

  setUp(() {
    final Directory directory = Directory.systemTemp.createTempSync(
      'laya_agent_config_',
    );
    addTearDown(() => directory.deleteSync(recursive: true));
    config = File('${directory.path}/rl_agent_config.json');
  });

  test('omitted optional fields use the established defaults', () {
    config.writeAsStringSync('{}');

    final settings = readAgentConfig(config);
    expect(settings.temperature, <double>[1.0, 1.0, 1.0]);
    expect(settings.temperatureByOptions, isEmpty);
    expect(settings.maxLen, 512);
    expect(settings.headMaxLen, 192);
  });

  test('sequential settings preserve valid calibrations and lengths', () {
    config.writeAsStringSync(
      '{"option_layout":"sequential","temperature":[0.75,1,1.25],'
      '"temperature_by_options":{"choice:3-5":0.625},'
      '"max_len":128,"head_max_len":64}',
    );

    final settings = readAgentConfig(config);
    expect(settings.temperature, <double>[0.75, 1.0, 1.25]);
    expect(settings.temperatureByOptions, <String, double>{
      'choice:3-5': 0.625,
    });
    expect(settings.maxLen, 128);
    expect(settings.headMaxLen, 64);
  });

  test(
    'calibration entries clamp finite numbers and default unreadable values',
    () {
      config.writeAsStringSync(
        '{"temperature":[0.125," 2.5e0 ",14],'
        '"temperature_by_options":{"choice:2":false,"choice:3-5":"noise",'
        '"choice:6-10":1e309,"choice:11+":"NaN","score:2":null,'
        '"score:3-5":{},"score:6-10":[],'
        '"score:11+":"0.125","noul:2":8,"noul:3-5":"1.75"}}',
      );

      final settings = readAgentConfig(config);
      expect(settings.temperature, <double>[0.5, 2.5, 5.0]);
      expect(settings.temperatureByOptions, <String, double>{
        'choice:2': 1.0,
        'choice:3-5': 1.0,
        'choice:6-10': 1.0,
        'choice:11+': 1.0,
        'score:2': 1.0,
        'score:3-5': 1.0,
        'score:6-10': 1.0,
        'score:11+': 0.5,
        'noul:2': 5.0,
        'noul:3-5': 1.75,
      });
    },
  );

  const Map<String, List<Object?>> invalidSettings = <String, List<Object?>>{
    'option_layout': <Object?>['parallel', 'unknown', null, 0, true],
    'temperature': <Object?>[
      <int>[1, 1],
      <int>[1, 1, 1, 1],
      1,
      null,
    ],
    'temperature_by_options': <Object?>[<int>[], 1, null],
  };
  for (final MapEntry<String, List<Object?>> field in invalidSettings.entries) {
    for (final Object? value in field.value) {
      final String input = jsonEncode(<String, Object?>{field.key: value});
      test('rejects $input with a field-specific error', () {
        config.writeAsStringSync(input);

        expect(
          () => readAgentConfig(config),
          throwsA(
            isA<StateError>().having(
              (StateError e) => e.message,
              'message',
              contains('${field.key} must be '),
            ),
          ),
        );
      });
    }
  }
}
