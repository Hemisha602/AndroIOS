import 'package:andro_ios/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app builds', (tester) async {
    await tester.pumpWidget(const AndroIOSApp());

    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('AndroIOS'), findsOneWidget);
  });
}
