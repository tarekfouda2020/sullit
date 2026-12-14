import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/usecases/use_case.dart';
import 'package:flutter_tdd/features/user/base/domain/entities/logout_params.dart';
import 'package:flutter_tdd/features/user/base/domain/repository/base_repository.dart';

class SetLogout implements UseCase<bool, LogoutParams> {
  @override
  Future<bool> call(LogoutParams params) async {
    var result = await getIt.get<BaseRepository>().logOut(params);
    return result.fold(
      (l) => false,
      (r) => r,
    );
  }
}
