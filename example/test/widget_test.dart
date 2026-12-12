import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_tts_plus_example/main.dart';

void main() {
  testWidgets('Play sends the entered text to the TTS plugin', (tester) async {
    const channel = MethodChannel('flutter_tts');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final spokenText = <Object?>[];

    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'getLanguages':
          return ['en-US'];
        case 'getVoices':
          return [
            {'name': 'Test Voice', 'locale': 'en-US'},
          ];
        case 'speak':
          spokenText.add(call.arguments);
          return 1;
        default:
          return 1;
      }
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Hello');
    await tester.tap(find.byIcon(Icons.play_arrow));
    await tester.pumpAndSettle();

    expect(spokenText, ['Hello']);
  });
}
