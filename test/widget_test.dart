import 'package:flutter_test/flutter_test.dart';

import 'package:journal/main.dart';
import 'package:journal/services/db_service.dart';
import 'package:journal/services/ai_service.dart';

void main() {
  testWidgets('Journal app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(JournalApp(dbService: DbService(), aiService: AiService()));
    await tester.pump();

    expect(find.text('Journal Dashboard'), findsOneWidget);
    expect(find.text('What are you doing?'), findsOneWidget);
  });
}
