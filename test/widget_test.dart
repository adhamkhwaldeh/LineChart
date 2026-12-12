import 'package:enpal_assignment/components/home_page.dart';
import 'package:enpal_assignment/di/di.dart';
import 'package:enpal_assignment/main.dart' as app;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App starts on the monitoring screen', (tester) async {
    SharedPreferences.setMockInitialValues({});
    addTearDown(() => getIt.reset());

    await tester.runAsync(app.main);
    await tester.pump();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(Tab), findsNWidgets(3));
    expect(tester.takeException(), isNull);
  });
}
