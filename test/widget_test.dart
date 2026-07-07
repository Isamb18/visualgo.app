import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:visualgo_app/main.dart';

void main() {
  testWidgets('Prueba inicial vacía', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Añadimos el parámetro obligatorio aquí en false para la prueba
    await tester.pumpWidget(const MyApp(isEquipoConfigured: false));

    // El resto lo puedes dejar comentado o borrarlo si no usas el contador por defecto:
    /*
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
    */
  });
}
