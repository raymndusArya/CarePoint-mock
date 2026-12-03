import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:carepoint/menu/chat_menu.dart';

void main() {
  testWidgets('cream card subtitle meets normal-text contrast', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(home: Scaffold(body: ChatMenu())),
    );

    final subtitle = tester.widget<Text>(
      find.text(
        'Create a consultation schedule to set up a conversation with a counselor.',
      ),
    );
    final foreground = subtitle.style!.color!;
    const background = Color(0xFFFAF2E6);

    expect(_contrastRatio(foreground, background), greaterThanOrEqualTo(4.5));
  });
}

double _contrastRatio(Color a, Color b) {
  final opaqueA = Color.alphaBlend(a, b);
  final luminances = [opaqueA.computeLuminance(), b.computeLuminance()]..sort();
  return (luminances[1] + 0.05) / (luminances[0] + 0.05);
}
