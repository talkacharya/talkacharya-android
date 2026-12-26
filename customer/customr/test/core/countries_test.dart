import 'package:customr/src/core/utils/countries.dart';
import 'package:customr/src/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

Country _of(String iso) => kCountries.firstWhere((c) => c.iso == iso);

void main() {
  test('the list is complete and has no country twice', () {
    expect(kCountries.length, greaterThan(200));
    expect(kCountries.map((c) => c.iso).toSet(), hasLength(kCountries.length));
    expect(_of('IN').name('hi'), 'भारत');
    for (final iso in kPopularCountries) {
      expect(kCountries.where((c) => c.iso == iso), hasLength(1));
    }
  });

  test('the flag is made from the ISO code', () {
    expect(Country.india.flag, '🇮🇳');
  });

  test('a number gets the dialling code and loses its leading 0', () {
    expect(_of('GB').number('07911123456'), '+447911123456');
    expect(_of('US').number('4155550100'), '+14155550100');
    // Italian numbers keep it
    expect(_of('IT').number('0612345678'), '+390612345678');
    expect(Validators.toE164(_of('AE').number('0501234567')), '+971501234567');
  });

  test('only India has a fixed length', () {
    expect(Country.india.accepts('98765432'), isFalse);
    expect(Country.india.accepts('9876543210'), isTrue);
    expect(_of('SG').accepts('81234567'), isTrue);
    expect(_of('SG').accepts('812'), isFalse);
  });

  test('search by name, code or dialling code', () {
    Iterable<String> found(String q) =>
        kCountries.where((c) => c.matches(q)).map((c) => c.iso);
    expect(found('united s'), contains('US'));
    expect(found('भारत'), contains('IN'));
    expect(found('+44'), contains('GB'));
    expect(found('zzz'), isEmpty);
  });
}
