import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_diary/main.dart';

void main() {
  testWidgets('shows the family tree and switches between the three screens', (tester) async {
    await tester.pumpWidget(const GenealogyDiaryApp());

    expect(find.text('가족 족보'), findsOneWidget);
    expect(find.text('김하늘'), findsOneWidget);

    await tester.tap(find.text('가족 일기'));
    await tester.pumpAndSettle();
    expect(find.text('가족 일기'), findsWidgets);
    expect(find.text('할머니 댁에서 보낸 하루'), findsOneWidget);

    await tester.tap(find.text('생일 일정'));
    await tester.pumpAndSettle();
    expect(find.text('다가오는 생일'), findsOneWidget);
    expect(find.text('김영수'), findsOneWidget);
  });
}
