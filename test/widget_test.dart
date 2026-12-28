
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../lib/Admin/admin_shell.dart';

void main() {
  testWidgets('iULAT Admin app loads successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AdminShell(),
      ),
    );

    expect(find.byType(AdminShell), findsOneWidget);
  });
}
