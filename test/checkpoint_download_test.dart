import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laya_flutter/src/checkpoint_store.dart';

void main() {
  final List<CheckpointArtifact> published = <CheckpointArtifact>[
    multilingualCheckpoint.graph,
    ...multilingualCheckpoint.companions,
  ];
  final List<CheckpointArtifact> fixtures = published.map((artifact) {
    final List<int> bytes = _fixtureBytes(artifact.name);
    return CheckpointArtifact(
      name: artifact.name,
      url: artifact.url,
      byteLength: bytes.length,
      sha256Hex: sha256.convert(bytes).toString(),
    );
  }).toList();
  final CheckpointArtifacts checkpoint = CheckpointArtifacts(
    graph: fixtures.first,
    companions: fixtures.skip(1).toList(),
  );
  final CheckpointArtifact graph = checkpoint.graph;
  final CheckpointArtifact tokenizer = checkpoint.companions.first;
  final CheckpointArtifact tokenizerConfig = checkpoint.companions[1];
  final CheckpointArtifact agentConfig = checkpoint.companions.last;
  late Directory cache;
  late List<Uri> requests;

  File cached(CheckpointArtifact artifact) =>
      File('${cache.path}/${artifact.name}');

  Stream<List<int>> goodResponse(Uri uri) {
    final CheckpointArtifact artifact = fixtures.singleWhere(
      (candidate) => candidate.url == uri.toString(),
    );
    final List<int> bytes = _fixtureBytes(artifact.name);
    return Stream<List<int>>.fromIterable(<List<int>>[
      bytes.sublist(0, 3),
      bytes.sublist(3),
    ]);
  }

  Future<void> install({
    FutureOr<Stream<List<int>>> Function(Uri)? reply,
    Iterable<File> hostGraphCandidates = const <File>[],
  }) {
    return HttpOverrides.runZoned(
      () => checkpoint.install(cache, hostGraphCandidates: hostGraphCandidates),
      createHttpClient: (_) =>
          _FixtureHttpClient(requests, reply ?? goodResponse),
    );
  }

  setUp(() async {
    cache = await Directory.systemTemp.createTemp('laya_checkpoint_download_');
    requests = <Uri>[];
    addTearDown(() => cache.delete(recursive: true));
  });

  test('requests the pinned revisions and publishes verified files', () async {
    await install();

    expect(requests.map((uri) => uri.toString()), <String>[
      'https://huggingface.co/mariojcr/laya-onnx/resolve/cf9638b909883f21c274608cbbbf2a07b60e1631/multilingual/laya-multilingual.onnx',
      'https://huggingface.co/convaiinnovations/laya-multilingual/resolve/adba930c04337bfac128ccf80f693e4c9af8ed55/tokenizer/tokenizer.json',
      'https://huggingface.co/convaiinnovations/laya-multilingual/resolve/adba930c04337bfac128ccf80f693e4c9af8ed55/tokenizer/tokenizer_config.json',
      'https://huggingface.co/convaiinnovations/laya-multilingual/resolve/adba930c04337bfac128ccf80f693e4c9af8ed55/rl_agent_config.json',
    ]);
    for (final CheckpointArtifact artifact in fixtures) {
      expect(
        await cached(artifact).readAsBytes(),
        _fixtureBytes(artifact.name),
      );
    }
    expect(await checkpoint.isComplete(cache), isTrue);
    expect(await cache.list().length, 4);
  });

  test(
    'altered bytes fail before publication, then a valid retry succeeds',
    () async {
      await expectLater(
        install(
          reply: (uri) => uri.toString() == tokenizer.url
              ? Stream<List<int>>.value(_wrongBytes(tokenizer.name))
              : goodResponse(uri),
        ),
        throwsA(
          isA<StateError>().having(
            (error) => error.message,
            'message',
            allOf(contains(tokenizer.name), contains('SHA-256')),
          ),
        ),
      );

      expect(await cached(graph).exists(), isFalse);
      expect(await cached(tokenizer).exists(), isFalse);
      expect(
        await cache.list().where((entry) => entry is Directory).isEmpty,
        isTrue,
      );
      expect(await checkpoint.isComplete(cache), isFalse);

      await install();
      expect(await checkpoint.isComplete(cache), isTrue);
    },
  );

  test(
    'repair verifies retained content and bypasses a wrong-digest host copy',
    () async {
      await cached(tokenizer).writeAsBytes(_wrongBytes(tokenizer.name));
      await cached(tokenizerConfig)
          .writeAsBytes(_fixtureBytes(tokenizerConfig.name));
      final Directory host = await Directory.systemTemp.createTemp(
        'laya_host_',
      );
      addTearDown(() => host.delete(recursive: true));
      final File wrongGraph = await File('${host.path}/wrong-graph.onnx')
          .writeAsBytes(_wrongBytes(graph.name));
      final File correctGraph = await File('${host.path}/correct-graph.onnx')
          .writeAsBytes(_fixtureBytes(graph.name));

      await install(hostGraphCandidates: <File>[wrongGraph, correctGraph]);

      expect(requests, <Uri>[
        Uri.parse(tokenizer.url),
        Uri.parse(agentConfig.url),
      ]);
      expect(await cached(graph).readAsBytes(), _fixtureBytes(graph.name));
      expect(
        await cached(tokenizer).readAsBytes(),
        _fixtureBytes(tokenizer.name),
      );
      expect(await checkpoint.isComplete(cache), isTrue);
    },
  );

  test('an interrupted repair cannot turn a complete-looking cache into a warm hit', () async {
    await cached(graph).writeAsBytes(_fixtureBytes(graph.name));
    await cached(tokenizerConfig)
        .writeAsBytes(_fixtureBytes(tokenizerConfig.name));
    await cached(agentConfig).writeAsBytes(_wrongBytes(agentConfig.name));

    Stream<List<int>> interrupt(Uri uri) async* {
      if (uri.toString() == agentConfig.url) {
        // Model the state after a missing file has been restored but before
        // the repair replacing the wrong-digest file can finish.
        await cached(tokenizer).writeAsBytes(_fixtureBytes(tokenizer.name));
        yield _fixtureBytes(agentConfig.name).take(3).toList();
        throw const SocketException('interrupted response');
      }
      yield* goodResponse(uri);
    }

    await expectLater(
      install(reply: interrupt),
      throwsA(
        isA<StateError>().having(
          (error) => error.message,
          'message',
          allOf(contains(agentConfig.name), contains('interrupted response')),
        ),
      ),
    );
    for (final CheckpointArtifact artifact in fixtures) {
      expect(await cached(artifact).length(), artifact.byteLength);
    }
    expect(
      await cached(agentConfig).readAsBytes(),
      _wrongBytes(agentConfig.name),
    );
    expect(await checkpoint.isComplete(cache), isFalse);
    expect(
      await cache.list().where((entry) => entry is Directory).isEmpty,
      isTrue,
    );

    requests.clear();
    await install();
    expect(requests, <Uri>[Uri.parse(agentConfig.url)]);
    expect(
      await cached(agentConfig).readAsBytes(),
      _fixtureBytes(agentConfig.name),
    );
    expect(await checkpoint.isComplete(cache), isTrue);
  });

  test(
    'concurrent attempts share one installation of the same cache',
    () async {
      final Completer<void> firstPaused = Completer<void>();
      final Completer<void> releaseFirst = Completer<void>();
      final Future<void> first = install(
        reply: (uri) async {
          if (uri.toString() == tokenizer.url) {
            firstPaused.complete();
            await releaseFirst.future;
          }
          return goodResponse(uri);
        },
      );

      await firstPaused.future;
      final Future<void> second = install(
        reply: (_) => throw StateError('duplicate download'),
      );
      releaseFirst.complete();
      await Future.wait(<Future<void>>[first, second]);

      expect(requests, fixtures.map((artifact) => Uri.parse(artifact.url)));
      expect(await checkpoint.isComplete(cache), isTrue);
      expect(await cache.list().length, 4);
    },
  );
}

List<int> _fixtureBytes(String name) => utf8.encode('fixture for $name');
List<int> _wrongBytes(String name) => _fixtureBytes(name)..[0] = 0;

final class _FixtureHttpClient implements HttpClient {
  _FixtureHttpClient(this.requests, this.reply);

  final List<Uri> requests;
  final FutureOr<Stream<List<int>>> Function(Uri) reply;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async {
    requests.add(url);
    return _FixtureRequest(await reply(url));
  }

  @override
  void close({bool force = false}) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final class _FixtureRequest implements HttpClientRequest {
  _FixtureRequest(this.body);

  final Stream<List<int>> body;

  @override
  Future<HttpClientResponse> close() async => _FixtureResponse(body);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final class _FixtureResponse extends Stream<List<int>>
    implements HttpClientResponse {
  _FixtureResponse(this.body);

  final Stream<List<int>> body;

  @override
  int get statusCode => HttpStatus.ok;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int>)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => body.listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
