import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';

void main() {
  testWidgets('Dog Club app loads correctly', (WidgetTester tester) async {

    // Cargar app
    await tester.pumpWidget(DogClubApp());

    // Verifica que exista el texto de tu pantalla inicial
    expect(find.text('Dog Club'), findsOneWidget);

    // Verifica tu nombre
    expect(find.text('Nicolas Rios Perales 6I'), findsOneWidget);
  });
}
