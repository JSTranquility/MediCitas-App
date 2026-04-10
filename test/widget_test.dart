import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:medicitas_app/main.dart';

void main() {
  testWidgets('Login renders correctly on mobile width', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MyApp(isLoggedIn: false));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('MediCitas RD'), findsOneWidget);
    expect(
      find.widgetWithText(ElevatedButton, 'Iniciar Sesión'),
      findsOneWidget,
    );
    expect(
      find.widgetWithText(OutlinedButton, 'Demo Paciente'),
      findsOneWidget,
    );
  });
}
