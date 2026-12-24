import 'package:bg_remover_app/features/bg_remover/providers/image_provider.dart';
import 'package:bg_remover_app/features/bg_remover/services/ai_engine.dart';
import 'package:bg_remover_app/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Stands in for the real engine, whose native library only exists on a device.
class _FakeAiEngine extends BgRemoverAiEngine {
  @override
  Future<void> initialize() async {}
}

void main() {
  testWidgets('The home screen offers the three ways to start', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          bgRemoverImageProvider.overrideWith(
            (ref) => BgRemoverImageNotifier(aiEngine: _FakeAiEngine()),
          ),
        ],
        child: const ExampleApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Single Image'), findsOneWidget);
    expect(find.text('Batch Process'), findsOneWidget);
    expect(find.text('Take Photo'), findsOneWidget);
  });
}
