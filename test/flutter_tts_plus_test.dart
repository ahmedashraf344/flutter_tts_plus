import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_tts_plus/flutter_tts_plus.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('speak uses the original method channel', () async {
    const channel = MethodChannel('flutter_tts');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final calls = <MethodCall>[];

    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return 1;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    expect(await FlutterTts().speak('Hello'), 1);
    expect(calls.single.method, 'speak');
    expect(calls.single.arguments, 'Hello');
  });
}
