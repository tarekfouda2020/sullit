import 'package:collection/collection.dart';
import 'package:flutter_tdd/core/constants/local_storage_keys.dart';
import 'package:flutter_tdd/core/helpers/global_state.dart';
import 'package:flutter_tdd/core/localization/localization_methods.dart';
import 'package:postcode_checker/postcode_checker.dart' as pc;

/// Validates postal codes against the country stored in [GlobalState]
/// (`GlobalStateKeys.countryCode`, set by the country-availability check).
class PostalCodeHelper {
  PostalCodeHelper._();

  static String? get globalCountryCode =>
      GlobalState.instance.get(GlobalStateKeys.countryCode) as String?;

  /// Returns a localized error, or null when valid.
  /// Empty input, unknown country or a country without a postal rule
  /// are not blocked.
  static String? validate(String? value, {String? countryCode}) {
    final postalCode = value?.trim() ?? "";
    if (postalCode.isEmpty) return null;
    final iso = (countryCode ?? globalCountryCode)?.toUpperCase();
    final country = pc.CountryCode.values.firstWhereOrNull((c) => c.code == iso);
    if (country == null || !pc.PostcodeChecker.hasPostalCodes(country)) {
      return null;
    }
    return pc.PostcodeChecker.validate(country, postalCode).isValid
        ? null
        : tr("invalidPostalCode");
  }
}
