import 'package:flutter_test/flutter_test.dart';
import 'package:tablefinder/data/locations.dart';

void main() {
  // Must match validCityCode in firestore.rules.
  const expectedCounts = {'TR': 81, 'BG': 28, 'GB': 12, 'IE': 26};

  for (final country in countryIds) {
    group(country, () {
      final list = provincesOf(country);

      test('has the expected number of provinces, coded 1..n in order', () {
        expect(list.length, expectedCounts[country]);
        for (var i = 0; i < list.length; i++) {
          expect(list[i].code, i + 1, reason: list[i].name);
        }
      });

      test('districts are unique, non-empty and fit the 40-char rule', () {
        for (final p in list) {
          expect(p.districts, isNotEmpty, reason: p.name);
          expect(p.districts.toSet().length, p.districts.length, reason: '${p.name} has duplicates');
          for (final d in p.districts) {
            expect(d.trim(), d);
            expect(d.length, inInclusiveRange(1, 40), reason: d);
          }
        }
      });
    });
  }

  test('prices', () {
    expect(formatPrice(12, currencyFor('GB'), 'en'), '£12');
    expect(formatPrice(12, currencyFor('IE'), 'en', country: 'IE'), '€12');
    expect(formatPrice(150, currencyFor('TR'), 'tr', country: 'TR'), '₺150');
    expect(formatPrice(10, currencyFor('BG'), 'bg', country: 'BG'), startsWith('€10 (≈'));
  });

  test('default country from the device locale', () {
    expect(countryForLocale('en', 'GB'), 'GB');
    expect(countryForLocale('en', 'IE'), 'IE');
    expect(countryForLocale('bg', 'BG'), 'BG');
    expect(countryForLocale('tr', 'TR'), 'TR');
    expect(countryForLocale('en', 'US'), 'TR');
  });

  test('unknown countries keep their code and have no places', () {
    expect(countryOrDefault('CA'), 'CA');
    expect(countryOrDefault(null), 'TR');
    expect(provinceOf('CA', 3), isNull);
  });

  test('Irish fadas sort with plain letters', () {
    final dublin = provincesOf('IE')[5];
    final sorted = districtsSortedOf(dublin, 'en');
    expect((sorted.indexOf('Dún Laoghaire') - sorted.indexOf('Dundrum')).abs(), 1);
  });
}
