import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:segui_pos/main.dart';

void main() {
  testWidgets('La app muestra la pantalla de login', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: SeguiPOSApp()));
    await tester.pumpAndSettle();

    expect(find.text('SeguiPOS'), findsOneWidget);
    expect(find.text('Sistema de Punto de Venta'), findsOneWidget);
  });
}
