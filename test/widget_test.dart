import 'package:flutter_test/flutter_test.dart';

import 'package:cineon/main.dart';

void main() {
  testWidgets('CineOn abre na tela inicial', (WidgetTester tester) async {
    await tester.pumpWidget(const CineOnApp());

    expect(find.text('CineOn'), findsOneWidget);
    expect(find.text('Início'), findsOneWidget);
  });
}
