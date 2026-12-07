import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/constants/local_storage_keys.dart';
import 'package:flutter_tdd/core/helpers/global_state.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/country_code_picker_sheet/country_code_picker_sheet_imports.dart';

class CountryCodePickerHelper {
  static Future<CountryCode?> pickCountryCode(BuildContext context) {
    return showModalBottomSheet<CountryCode?>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.colors.transparent,
      enableDrag: true,
      shape: const RoundedRectangleBorder(
        borderRadius: Dimens.topRadius12Px,
      ),
      builder: (_) => const CountryCodePickerSheet(),
    );
  }


  static CountryCode defaultCountry() {
    String? savedCode = GlobalState.instance.get(GlobalStateKeys.countryCode);
    final country = CountryCode.fromCode(savedCode) ?? uaeCountry;
    return country;
  }

  static  CountryCode get uaeCountry {
   return const CountryCode(
        name: 'United Arab Emirates', code: 'AE', dialCode: '+971');
  }




}
