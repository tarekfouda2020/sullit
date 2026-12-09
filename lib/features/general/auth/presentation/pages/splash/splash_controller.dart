// ignore_for_file: use_build_context_synchronously

part of 'splash_imports.dart';

class SplashController {


  bool _isCountryAvailable = true;


  Future<void> initScreen(BuildContext context) async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getUserCurrentLocation(context);
    });
  }

  Future<void> getUserCurrentLocation(BuildContext context) async {
     updateLang(context);
    await fetchLocationIqKey();
    final locationService = getIt<LocationService>();
    final granted = await locationService.requestWhenInUsePermission();
    if (granted) {
      final loc = await locationService.getCurrentLocation();
      if (loc != null) {
        locationService.setUserLocation(loc);
        await locationService.setCountryCode(saveData: false);
        await checkCountryAvailability();
        fetchCurrency();
      }else{
        GlobalState.instance.set(GlobalStateKeys.isCountryAvailable, false);
        // GlobalState.instance.set(GlobalStateKeys.countryCode, "AE");
        // GlobalState.instance.set(GlobalStateKeys.currencySymbol, "AED");
      }
    }else{
      CustomToast.showSimpleToast(msg: "App need your location to work properly");
      GlobalState.instance.set(GlobalStateKeys.isCountryAvailable, false);
    }
    if (!context.mounted) return;
    manipulateSaveData(context);
  }

  /// remote LocationIQ key first: location calls below depend on it.
  /// any failure keeps the bundled key
  Future<void> fetchLocationIqKey() async {
    final result = await FirebaseRtdbHelper.instance.getLocationIqKey();
    result.fold(
      (failure) => log("iq key: keeping bundled value"),
      (key) => LocationIqHelper.instance.setKey(key),
    );
  }

  Future<void> checkCountryAvailability() async {
    var code = getIt<LocationService>().currentCountryCode;
    // var code = "AE";
    final isAvailable = await IsCountryAvailable().call(code).then((value) => _isCountryAvailable = value);
    GlobalState.instance.set(GlobalStateKeys.isCountryAvailable, isAvailable);
    if(isAvailable){
      GlobalState.instance.set(GlobalStateKeys.isCountryAvailable, isAvailable);
      GlobalState.instance.set(GlobalStateKeys.countryCode, code);
    }
    log("country=$code available=$isAvailable");
  }

  Future<void> fetchCurrency() async {
    if(_isCountryAvailable){
      try {
        final symbol = await GetCurrency().call(NoParams());
        if (symbol != null && symbol.isNotEmpty) {
          GlobalState.instance.set(GlobalStateKeys.currencySymbol, symbol);
        }else{
          /// default currency
          GlobalState.instance.set(GlobalStateKeys.currencySymbol, "AED");
        }
      } catch (e, s) {
        log("currency error: $e\n$s");
      }
    }
  }

  Future<void> manipulateSaveData(BuildContext context) async {
    updateLang(context);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var strUser = prefs.get("user");
    if (strUser != null) {
      try {
        var deviceToken = await getIt<GetDeviceId>().deviceId;
        GlobalState.instance.set(GlobalStateKeys.deviceToken, deviceToken);
      } catch (e) {
        log(" error $e");
      }
      context.read<DeviceCubit>().updateUserAuth(true);
      UserDomainModel user = UserDomainModel.fromJson(json.decode("$strUser"));
      GlobalState.instance.set("token", user.token);
      context.read<UserCubit>().onUpdateUserData(user);
      await Future.delayed(const Duration(milliseconds: 300));
      FacebookEventsHelper.instance.addUserDataEvent(user);
      AutoRouter.of(context).push(HomeRoute(index: 0));
      getIt<DeepLinkService>().setAppReady();
    } else {
      context.read<DeviceCubit>().updateUserAuth(false);
      await Future.delayed(const Duration(milliseconds: 300));
      AutoRouter.of(context).push(HomeRoute(index: 0));
      getIt<DeepLinkService>().setAppReady();
    }
  }

  /// back-end lang code is different from local lang code
  Future<void> updateLang(BuildContext context) async {
    await SharedPreferences.getInstance().then(
      (lang) {
        String? value = lang.getString(LangCodeHelper.langKey);
        context.read<DeviceCubit>().updateLanguage(
              Locale(
                value ?? LangCodeHelper.langEN,
                getCountryLangCode(value ?? LangCodeHelper.langEN),
              ),
            );
        if (value == LangCodeHelper.langAR) {
          value = LangTypeEnum.arabic.getLangCode();
        }
        if (value == LangCodeHelper.langBN) {
          value = LangTypeEnum.bangladesh.getLangCode();
        }
        if (value == LangCodeHelper.langUR) {
          value = LangTypeEnum.urdu.getLangCode();
        }
        GlobalState.instance.set(LangCodeHelper.langKey, value ?? LangCodeHelper.langEN);
      },
    );
  }

  String getCountryLangCode(String code) {
    switch (code) {
      case LangCodeHelper.langAR:
        return "SA";
      case LangCodeHelper.langEN:
        return "US";
      case LangCodeHelper.langBN:
        return "BD";
      default:
        return "US";
    }
  }
}
