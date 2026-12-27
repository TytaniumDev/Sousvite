import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sousvite_widgetbook/src/helpers/preview.dart';
import 'package:widgetbook/widgetbook.dart';

void main() {
  group(Preview, () {
    const box = SizedBox(key: Key('box'), width: 500, height: 10);

    testWidgets('limits the width to a phone by default', (tester) async {
      await tester.pumpWidget(const Preview(child: box));

      expect(tester.getSize(find.byKey(const Key('box'))).width, 360);
    });

    testWidgets('lets the child size itself without a limit', (tester) async {
      await tester.pumpWidget(const Preview(maxWidth: null, child: box));

      expect(tester.getSize(find.byKey(const Key('box'))).width, 500);
    });

    group('as a story setup', () {
      final args = _Args();

      testWidgets('phone frames the story at a phone width', (tester) async {
        await tester.pumpWidget(
          Builder(builder: (context) => Preview.phone(context, box, args)),
        );

        expect(tester.getSize(find.byKey(const Key('box'))).width, 360);
      });

      testWidgets('fit lets the story size itself', (tester) async {
        await tester.pumpWidget(
          Builder(builder: (context) => Preview.fit(context, box, args)),
        );

        expect(tester.getSize(find.byKey(const Key('box'))).width, 500);
      });
    });
  });
}

/// Args for a story with none.
class _Args() extends StoryArgs<SizedBox> {
  @override
  List<Arg<Object?>?> get list => [];
}
