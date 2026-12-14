import 'package:flutter_test/flutter_test.dart';
import 'package:main_library/main_library.dart';

void main() {
  test('round-trips an API error through the public library', () {
    final json = {'status': false, 'message': 'Unable to load results'};

    final response = BaseErrorResponse.fromJson(json);

    expect(response.status, isFalse);
    expect(response.message, 'Unable to load results');
    expect(response.toJson(), json);
  });

 }
