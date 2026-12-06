import 'package:flutter_test/flutter_test.dart';
import 'package:learnexpo/app/learnexpo_app.dart';

void main() {
  testWidgets('renders the LearnExpo movement proposition', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const LearnExpoApp());

    expect(find.text('LearnExpo'), findsWidgets);
    expect(find.textContaining('Grow into'), findsOneWidget);
    expect(find.text('Explore your potential'), findsOneWidget);
  });
}
