import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import 'bulgaria_locations.dart';
import 'ireland_locations.dart';
import 'turkey_locations.dart';
import 'uk_locations.dart';

/// Supported countries (ISO 3166-1 alpha-2; the UK is 'GB'). Documents without
/// a `country` field are Turkish (they predate multi-country support). A code
/// this version doesn't know (a country added later) is kept as is: it has no
/// places, so its in-person listings show no location instead of a wrong one.
const countryIds = ['TR', 'BG', 'GB', 'IE'];
const defaultCountry = 'TR';

String countryOrDefault(Object? value) => value is String && value.isNotEmpty ? value : defaultCountry;

String countryLabel(AppLocalizations l10n, String id) => switch (id) {
      'BG' => l10n.countryBulgaria,
      'GB' => l10n.countryUnitedKingdom,
      'IE' => l10n.countryIreland,
      'TR' => l10n.countryTurkey,
      _ => id,
    };

/// Label of the first location level: il / oblast / region / county.
String provinceLevelLabel(AppLocalizations l10n, String country) => switch (country) {
      'GB' => l10n.regionLabel,
      'IE' => l10n.countyLabel,
      _ => l10n.cityLabel,
    };

/// Label of the second location level: ilçe / municipality / town.
String districtLevelLabel(AppLocalizations l10n, String country) =>
    country == 'GB' || country == 'IE' ? l10n.townLabel : l10n.districtLabel;

/// Default country for a new profile, from the device locale.
String countryForLocale(String languageCode, String? countryCode) => switch ((languageCode, countryCode)) {
      ('bg', _) => 'BG',
      (_, 'GB') => 'GB',
      (_, 'IE') => 'IE',
      _ => defaultCountry,
    };

List<Province> provincesOf(String country) => switch (country) {
      'BG' => bulgarianProvinces,
      'GB' => ukRegions,
      'IE' => irishCounties,
      'TR' => provinces,
      _ => const [],
    };

Province? provinceOf(String country, int? code) {
  final list = provincesOf(country);
  if (code == null || code < 1 || code > list.length) return null;
  return list[code - 1];
}

/// Bulgarian place names are shown in Cyrillic in the Bulgarian UI.
bool _useLocal(String uiLanguage) => uiLanguage == 'bg';

String provinceName(Province p, String uiLanguage) =>
    _useLocal(uiLanguage) ? (p.localName ?? p.name) : p.name;

String districtName(Province p, String district, String uiLanguage) =>
    _useLocal(uiLanguage) ? (p.localDistricts?[district] ?? district) : district;

List<Province> provincesSortedOf(String country, String uiLanguage) =>
    [...provincesOf(country)]..sort((a, b) => compareTurkish(provinceName(a, uiLanguage), provinceName(b, uiLanguage)));

List<String> districtsSortedOf(Province p, String uiLanguage) =>
    [...p.districts]..sort((a, b) => compareTurkish(districtName(p, a, uiLanguage), districtName(p, b, uiLanguage)));

/// "Kadıköy, İstanbul" / "Младост, София (столица), България" / "Leeds, Yorkshire and the Humber, United Kingdom".
String placeLabel(AppLocalizations l10n, String uiLanguage, String country, int? cityCode, String? district) {
  final p = provinceOf(country, cityCode);
  if (p == null) return '';
  return [
    if (district != null) districtName(p, district, uiLanguage),
    provinceName(p, uiLanguage),
    if (country != defaultCountry) countryLabel(l10n, country),
  ].join(', ');
}

// Prices: Turkey in lira; the UK in pounds; Bulgaria (since 1 Jan 2026) and
// Ireland in euro. Bulgarian prices also show the lev equivalent at the fixed
// conversion rate for people still thinking in leva.
const bgnPerEur = 1.95583;

String currencyFor(String country) => switch (country) {
      'BG' || 'IE' => 'EUR',
      'GB' => 'GBP',
      'TR' => 'TRY',
      _ => '',
    };

String currencySymbol(String currency) => switch (currency) {
      'EUR' => '€',
      'GBP' => '£',
      'TRY' => '₺',
      _ => currency.isEmpty ? '' : '$currency ',
    };

String formatPrice(int price, String currency, String locale, {String? country}) {
  final text = '${currencySymbol(currency)}$price';
  if (country != 'BG') return text;
  final leva = NumberFormat('#,##0.00', locale).format(price * bgnPerEur);
  return '$text (≈$leva лв)';
}
