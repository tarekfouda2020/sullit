// ignore_for_file: use_build_context_synchronously
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/custom_toast.dart';
import 'package:flutter_tdd/core/helpers/facebook_events_helper.dart';
import 'package:flutter_tdd/core/helpers/get_device_id.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_state.dart';
import 'package:flutter_tdd/core/localization/localization_methods.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/usecases/use_case.dart';
import 'package:flutter_tdd/features/general/auth/domain/models/user_domain_model.dart';
import 'package:flutter_tdd/features/general/auth/domain/use_cases/set_delete_account.dart';
import 'package:flutter_tdd/features/general/auth/presentation/manager/user_cubit/user_cubit.dart';
import 'package:flutter_tdd/features/user/base/domain/entities/logout_params.dart';
import 'package:flutter_tdd/features/user/base/domain/use_cases/log_out.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
class AuthHelper {
  Future<void> onLogOut(BuildContext context) async {
    var deviceToken = await getIt<GetDeviceId>().deviceId;
    var params = LogoutParams(deviceToken: deviceToken);
    print("==>>>> json body ${params.toJson()}<<<<====");
    return await SetLogout().call(params).then(
      (value) async {
        await clearUserData(context);
        CustomToast.showSimpleToast(
          msg: tr('successLoggedOut'),
          type: ToastType.success,
        );

        AutoRouter.of(context).push(
          HomeRoute(index: 0),
        );
      },
    );
  }

  Future<void> clearUserData(BuildContext context) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.clear();
    pref.remove("user");
    context.read<DeviceCubit>().updateUserAuth(false);
    context.read<UserCubit>().onUpdateUserData(UserDomainModel());
    GlobalState.instance.set("token", null);
  }

  Future<void> deleteAccount(BuildContext context) async {
    return await SetDeleteAccount().call(NoParams()).then(
      (value) async {
        await clearUserData(context);
        CustomToast.showSimpleToast(
          msg: tr('successDeletedAccount'),
          type: ToastType.success,
        );
        FacebookEventsHelper.instance.clearUserData();
        AutoRouter.of(context).push(
          HomeRoute(index: 0),
        );
      },
    );
  }
}
