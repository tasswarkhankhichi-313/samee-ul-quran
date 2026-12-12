import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:samee_ul_quran/main.dart';

void main() {
  testWidgets('shows the supplied splash and exact dashboard artwork',
      (tester) async {
    await tester.pumpWidget(const SameeUlQuranApp());

    // The supplied splash is a single full-screen artwork, not separate text.
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/splash_reference.jpg',
      ),
      findsOneWidget,
    );

    // Advance through the splash transition to the dashboard.
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pump();

    // The dashboard is also rendered from the approved reference artwork.
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/dashboard_reference.jpg',
      ),
      findsOneWidget,
    );
  });
}
