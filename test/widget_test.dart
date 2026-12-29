import 'package:flutter_test/flutter_test.dart';
import 'package:poletrack/main.dart';

void main() {
  testWidgets('home screen shows title and empty state', (tester) async {
    await tester.pumpWidget(const PoleTrackApp());

    expect(find.text('PoleTrack'), findsOneWidget);
    expect(find.text('No poles yet'), findsOneWidget);
  });
}
