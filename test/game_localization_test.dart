import 'package:flutter_test/flutter_test.dart';
import 'package:astrocadet/localization/game_localization.dart';

void main() {
  setUp(() => gameArabic.value = false);

  test('English remains the default language', () {
    expect(gameText('SETTINGS'), 'SETTINGS');
  });

  test('Arabic translates fixed and dynamic game labels', () {
    gameArabic.value = true;

    expect(gameText('SETTINGS'), 'الإعدادات');
    expect(gameText('Panels: 3 / 6'), 'الألواح: 3 / 6');
  });
}
