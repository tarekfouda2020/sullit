import 'package:flutter_tdd/core/constants/local_storage_keys.dart';
import 'package:flutter_tdd/core/helpers/global_state.dart';

class AppConstants {
  const AppConstants._();

  static const AppConstants instance = AppConstants._();

  /// ISO2 country code of UAE
  static const String uaeCountryCode = "AE";

  /// stored country code, UAE is the default
  /// missing (LocationIQ failed / permission denied) -> seed UAE in GlobalState
  static String get countryCode {
    final stored =
        (GlobalState.instance.get(GlobalStateKeys.countryCode) as String?)
            ?.trim();
    if (stored == null || stored.isEmpty) {
      GlobalState.instance.set(GlobalStateKeys.countryCode, uaeCountryCode);
      return uaeCountryCode;
    }
    return stored.toUpperCase();
  }

  /// true when stored country code is UAE -> show legacy dirham glyph
  static bool get isUAE => countryCode == uaeCountryCode;

  final String appId = "ua.suliit.com";

  final  String iosAppId = "6473451976";

  final String pusherApiKey = "038e26973cf919b7";

  /// Time in milliseconds
  final int debounceTimeInBackGround = 300;

  /// Time in milliseconds
  final int debounceTimeSearch = 500;

  final int paginationLimit = 10;

  final String baseShareLink = "https://mushrifcoop.com";
}
