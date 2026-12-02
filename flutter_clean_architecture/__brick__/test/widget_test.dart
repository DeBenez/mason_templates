import 'package:flutter_test/flutter_test.dart';
import 'package:{{project_name}}/app/app.dart';
import 'package:{{project_name}}/app/di/injection.dart';

void main() {
  testWidgets('renders the starter tasks screen', (tester) async {
    configureDependencies();
    await tester.pumpWidget(const StarterApp());
    await tester.pumpAndSettle();

    expect(find.text('Starter tasks'), findsOneWidget);
    expect(find.text('Explore the starter architecture'), findsOneWidget);
  });
}
