import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gemma_chat/app.dart';
import 'package:gemma_chat/features/sessions/presentation/session_provider.dart';
import 'package:gemma_chat/features/settings/presentation/settings_provider.dart';

class _TestDarkMode extends DarkModeNotifier {
  @override
  bool build() => false;
}

void main() {
  testWidgets('저장된 대화가 없으면 새 대화 안내를 표시한다', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          darkModeProvider.overrideWith(_TestDarkMode.new),
          sessionsProvider.overrideWith((ref) => Stream.value(const [])),
        ],
        child: const GemmaChatApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Gemma Chat'), findsOneWidget);
    expect(find.text('대화가 없습니다'), findsOneWidget);
    expect(find.text('새 대화를 시작해보세요!'), findsOneWidget);
  });
}
