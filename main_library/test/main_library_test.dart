import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_library/extensions/hooks/SuperclusterMutableControllerHooks.dart';
import 'package:main_library/main_library.dart';

void main() {
  test('round-trips an API error through the public library', () {
    final json = {'status': false, 'message': 'Unable to load results'};

    final response = BaseErrorResponse.fromJson(json);

    expect(response.status, isFalse);
    expect(response.message, 'Unable to load results');
    expect(response.toJson(), json);
  });

  testWidgets('disposes the clustering controller', (tester) async {
    final disposed = <Object>[];
    late Object controller;

    Widget buildHook(int key) => HookBuilder(
      builder: (context) {
        controller = useSuperclusterMutableController(
          create: Object.new,
          dispose: disposed.add,
          keys: [key],
        );
        return const SizedBox.shrink();
      },
    );

    await tester.pumpWidget(buildHook(1));
    final first = controller;
    await tester.pumpWidget(buildHook(1));
    expect(controller, same(first));
    expect(disposed, isEmpty);

    await tester.pumpWidget(buildHook(2));
    final second = controller;
    expect(second, isNot(same(first)));
    expect(disposed, [first]);

    await tester.pumpWidget(const SizedBox.shrink());
    expect(disposed, [first, second]);
  });
}
