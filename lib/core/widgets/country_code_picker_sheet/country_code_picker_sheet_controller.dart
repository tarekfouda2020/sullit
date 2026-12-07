part of 'country_code_picker_sheet_imports.dart';

class CountryCodePickerSheetController {
  final TextEditingController searchController = TextEditingController();
  final List<CountryCode> _allCountries =
      const FlCountryCodePicker().countryCodes;
  late final GenericBloc<List<CountryCode>> countriesCubit =
      GenericBloc<List<CountryCode>>(_allCountries);

  /// Unifies Arabic letter variants so "امارات" matches "الإمارات".
  String _normalize(String value) => value
      .toLowerCase()
      .replaceAll(RegExp('[أإآ]'), 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي')
      .trim();

  /// Matches ISO code, dial code (with/without +) and en/ar names
  /// regardless of the current app language.
  void onSearch(String query) {
    final q = _normalize(query);
    if (q.isEmpty) {
      countriesCubit.onUpdateData(_allCountries);
      return;
    }
    final result = _allCountries.where((c) {
      final names = CountryLocalizationHelper.getCountryLanguages(c.code);
      return [
        c.name,
        c.code,
        c.dialCode,
        c.dialCode.replaceFirst('+', ''),
        ...names.values,
      ].any((v) => _normalize(v).contains(q));
    }).toList();
    countriesCubit.onUpdateData(result);
  }

  String displayName(BuildContext context, CountryCode country) {
    final lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    final name =
        CountryLocalizationHelper.getCountryNameInLanguage(country.code, lang);
    // Helper returns the ISO code when country is missing from its map.
    return name == country.code ? country.name : name;
  }

  void dispose() {
    searchController.dispose();
    countriesCubit.close();
  }
}
