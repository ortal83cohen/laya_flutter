import 'dart:io';

import 'package:crypto/crypto.dart';

/// Fills [directory] with the multilingual artifacts needed for offline inference.
typedef CheckpointDownloader = Future<void> Function(Directory directory);

/// Caller-chosen cache for the multilingual Laya ONNX graph and companions.
///
/// Required on-disk names (never [modelSafetensorsFileName]):
/// - [onnxFileName] from Hugging Face [onnxRepoId] at [onnxRepoPath]
/// - [tokenizerFileName], [tokenizerConfigFileName], [rlAgentConfigFileName]
///   from Hugging Face [companionsRepoId]
final class CheckpointStore {
  /// Creates a store for [cacheDirectory] that uses [download] when incomplete.
  CheckpointStore({required this.cacheDirectory, required this.download});

  /// Hugging Face repo that publishes the multilingual ONNX graph.
  static const String onnxRepoId = 'mariojcr/laya-onnx';

  /// Path inside [onnxRepoId] for the multilingual graph.
  static const String onnxRepoPath = 'multilingual/laya-multilingual.onnx';

  /// Hugging Face repo for tokenizer and temperature companions.
  static const String companionsRepoId = 'convaiinnovations/laya-multilingual';

  /// ONNX graph file name stored under the cache directory.
  static const String onnxFileName = 'laya-multilingual.onnx';

  /// Expected byte length of a complete [onnxFileName].
  static const int expectedOnnxBytes = 1290466290;

  /// Tokenizer vocabulary file name.
  static const String tokenizerFileName = 'tokenizer.json';

  /// Tokenizer settings file name.
  static const String tokenizerConfigFileName = 'tokenizer_config.json';

  /// Agent temperature and decoding config file name.
  static const String rlAgentConfigFileName = 'rl_agent_config.json';

  /// Official Hub weights file — not required and must not be downloaded.
  static const String modelSafetensorsFileName = 'model.safetensors';

  /// Filenames that must exist for a complete local copy.
  static const List<String> requiredArtifactNames = <String>[
    onnxFileName,
    tokenizerFileName,
    tokenizerConfigFileName,
    rlAgentConfigFileName,
  ];

  /// Directory that holds the local multilingual artifacts.
  final Directory cacheDirectory;

  /// Writer used when the cache is incomplete.
  final CheckpointDownloader download;

  /// Ensures a complete local copy exists under [cacheDirectory].
  ///
  /// Invokes [download] only when the copy is incomplete. After a successful
  /// download the directory must be complete; otherwise this call fails.
  Future<void> ensureLocal() async {
    if (await isComplete()) {
      return;
    }
    await cacheDirectory.create(recursive: true);
    await download(cacheDirectory);
    if (!await isComplete()) {
      throw StateError(
        'Multilingual checkpoint cache is still incomplete at '
        '${cacheDirectory.path}',
      );
    }
  }

  /// Whether every artifact is nonempty, with a matching ONNX size and no
  /// unfinished repair.
  Future<bool> isComplete() =>
      multilingualCheckpoint.isComplete(cacheDirectory);
}

const String _graphRevision = 'cf9638b909883f21c274608cbbbf2a07b60e1631';
const String _companionRevision = 'adba930c04337bfac128ccf80f693e4c9af8ed55';
const String _companionsBase =
    'https://huggingface.co/${CheckpointStore.companionsRepoId}/resolve/$_companionRevision';

/// Verified Hub sources and on-disk fingerprints for the bundled checkpoint.
const CheckpointArtifacts multilingualCheckpoint = CheckpointArtifacts(
  graph: CheckpointArtifact(
    name: CheckpointStore.onnxFileName,
    url:
        'https://huggingface.co/${CheckpointStore.onnxRepoId}/resolve/$_graphRevision/${CheckpointStore.onnxRepoPath}',
    byteLength: CheckpointStore.expectedOnnxBytes,
    sha256Hex:
        'cd4dec3947fd659b7bd79bfb0b17ca7615c6ab43a381198c94fdd97665b08974',
  ),
  companions: <CheckpointArtifact>[
    CheckpointArtifact(
      name: CheckpointStore.tokenizerFileName,
      url: '$_companionsBase/tokenizer/tokenizer.json',
      byteLength: 34363188,
      sha256Hex:
          '609d8f4c067cd3950f88594c5a802616cea245823836ef5848ee4fc40aab5b6f',
    ),
    CheckpointArtifact(
      name: CheckpointStore.tokenizerConfigFileName,
      url: '$_companionsBase/tokenizer/tokenizer_config.json',
      byteLength: 502,
      sha256Hex:
          '424b69444bf7b5809dc2cd2e36d0bd71b8055124dd24274d6db3c655d38205e7',
    ),
    CheckpointArtifact(
      name: CheckpointStore.rlAgentConfigFileName,
      url: '$_companionsBase/rl_agent_config.json',
      byteLength: 472,
      sha256Hex:
          '25061739243b617ad88d1219ba6f8a9c86c5881ca28df024fa2d9b3b2fcc30c6',
    ),
  ],
);

/// Installs or repairs the pinned multilingual checkpoint in [directory].
///
/// Verified copies of the ONNX file under the host's .cache/laya_flutter
/// directory can be used in place of a download.
Future<void> downloadMultilingualCheckpoint(Directory directory) {
  final String? home = Platform.environment['HOME'];
  final List<File> candidates = <File>[
    if (home != null && home.isNotEmpty) ...<File>[
      File('$home/.cache/laya_flutter/onnx/${CheckpointStore.onnxRepoPath}'),
      File('$home/.cache/laya_flutter/${CheckpointStore.onnxFileName}'),
    ],
  ];
  return multilingualCheckpoint.install(
    directory,
    hostGraphCandidates: candidates,
  );
}

/// A pinned artifact and its expected content.
final class CheckpointArtifact {
  /// Describes a file as stored in the cache and as served by the Hub.
  const CheckpointArtifact({
    required this.name,
    required this.url,
    required this.byteLength,
    required this.sha256Hex,
  });

  /// Basename in the cache.
  final String name;

  /// URL at an immutable revision of the Hub repository.
  final String url;

  /// Expected bytes on disk.
  final int byteLength;

  /// Expected SHA-256 digest in hexadecimal.
  final String sha256Hex;

  Future<bool> _matches(File file) async {
    if (!await file.exists() || await file.length() != byteLength) {
      return false;
    }
    final Digest digest = await sha256.bind(file.openRead()).single;
    return digest.toString() == sha256Hex;
  }
}

/// The graph and runtime companions installed as a checkpoint.
final class CheckpointArtifacts {
  /// Defines the files expected in the cache.
  const CheckpointArtifacts({required this.graph, required this.companions});

  static final Map<String, Future<void>> _installs = <String, Future<void>>{};

  /// ONNX graph artifact.
  final CheckpointArtifact graph;

  /// Tokenizer and agent settings artifacts.
  final List<CheckpointArtifact> companions;

  /// Checks the legacy cache layout without reading artifact contents.
  Future<bool> isComplete(Directory directory) async {
    final File marker = _repairMarker(directory);
    final File graphFile = _fileIn(directory, graph.name);
    if (await marker.exists() ||
        !await graphFile.exists() ||
        await graphFile.length() != graph.byteLength) {
      return false;
    }
    for (final CheckpointArtifact artifact in companions) {
      final File file = _fileIn(directory, artifact.name);
      if (!await file.exists() || await file.length() == 0) {
        return false;
      }
    }
    return !await marker.exists();
  }

  /// Verifies retained files and stages all replacements before publication.
  Future<void> install(
    Directory directory, {
    Iterable<File> hostGraphCandidates = const <File>[],
  }) async {
    await directory.create(recursive: true);
    final String path = await directory.resolveSymbolicLinks();
    return _installs.putIfAbsent(
      path,
      () => _install(Directory(path), hostGraphCandidates).whenComplete(() {
        _installs.remove(path);
      }),
    );
  }

  Future<void> _install(
    Directory directory,
    Iterable<File> hostGraphCandidates,
  ) async {
    final File marker = await _repairMarker(directory).create();
    final Directory staging = await directory.createTemp('.laya-checkpoint-');
    final Map<File, File> replacements = <File, File>{};
    HttpClient? client;
    try {
      for (final CheckpointArtifact artifact in <CheckpointArtifact>[
        graph,
        ...companions,
      ]) {
        final File target = _fileIn(directory, artifact.name);
        final File staged = _fileIn(staging, artifact.name);
        try {
          if (await artifact._matches(target)) {
            continue;
          }
          if (artifact != graph ||
              !await _stageHostGraph(hostGraphCandidates, target, staged)) {
            await _download(artifact, staged, client ??= HttpClient());
          }
          replacements[staged] = target;
        } catch (error) {
          throw StateError('Could not install ${artifact.name}: $error');
        }
      }

      // The marker remains when publication stops partway through. Another
      // open will verify all files even if the required filenames now exist.
      for (final MapEntry<File, File> replacement in replacements.entries) {
        await replacement.key.rename(replacement.value.path);
      }
    } finally {
      client?.close(force: true);
      await staging.delete(recursive: true);
    }
    try {
      await marker.delete();
    } on PathNotFoundException {
      // A concurrent successful install may have already cleared it.
    }
  }

  Future<bool> _stageHostGraph(
    Iterable<File> candidates,
    File target,
    File staged,
  ) async {
    for (final File candidate in candidates) {
      try {
        if (candidate.absolute.path == target.absolute.path ||
            !await candidate.exists() ||
            await candidate.length() != graph.byteLength) {
          continue;
        }
        await candidate.copy(staged.path);
        if (await graph._matches(staged)) {
          return true;
        }
      } on FileSystemException {
        // A missing or unreadable host cache can be replaced by a download.
      }
    }
    return false;
  }
}

File _fileIn(Directory directory, String name) =>
    File('${directory.path}${Platform.pathSeparator}$name');

File _repairMarker(Directory directory) =>
    _fileIn(directory, '.laya-checkpoint-repair');

Future<void> _download(
  CheckpointArtifact artifact,
  File staged,
  HttpClient client,
) async {
  final HttpClientRequest request = await client.getUrl(
    Uri.parse(artifact.url),
  );
  final HttpClientResponse response = await request.close();
  if (response.statusCode != HttpStatus.ok) {
    throw StateError('HTTP ${response.statusCode}');
  }

  final RandomAccessFile output = await staged.open(mode: FileMode.write);
  try {
    await for (final List<int> chunk in response) {
      await output.writeFrom(chunk);
    }
  } finally {
    await output.close();
  }
  if (!await artifact._matches(staged)) {
    throw StateError('Expected length or SHA-256 did not match');
  }
}
