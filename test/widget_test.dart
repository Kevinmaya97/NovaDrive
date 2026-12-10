import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:novadriver/core/widgets/nova_widgets.dart';

void main() {
  testWidgets('NovaCard responds to taps', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NovaCard(onTap: () => taps++, child: const Text('Abrir')),
        ),
      ),
    );
    await tester.tap(find.text('Abrir'));
    expect(taps, 1);
  });
}
