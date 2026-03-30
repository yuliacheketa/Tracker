import 'package:flutter_test/flutter_test.dart';

import 'package:todo_app/main.dart';

void main() {
  testWidgets('TodoApp shows splash', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());
    expect(find.text('Todo'), findsOneWidget);
  });
}
