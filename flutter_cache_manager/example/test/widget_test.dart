import 'package:example/plugin_example/download_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows download progress', (tester) async {
    final cacheManager = FakeCacheManager();
    final stream = cacheManager.getFileStream(
      'https://example.invalid/file',
      withProgress: true,
    );
    await tester.pumpWidget(
      MaterialApp(
        home: DownloadPage(
          fileStream: stream,
          downloadFile: () {},
          clearCache: () {},
          removeFile: () {},
        ),
      ),
    );
    await tester.pump();

    final indicator = tester.widget<CircularProgressIndicator>(
      find.byType(CircularProgressIndicator),
    );
    expect(indicator.value, 0.25);
  });
}

class FakeCacheManager extends Fake implements BaseCacheManager {
  @override
  Stream<FileResponse> getFileStream(
    String url, {
    String? key,
    Map<String, String>? headers,
    bool withProgress = false,
  }) => Stream.value(DownloadProgress(url, 100, 25));
}
