import 'package:dartz/dartz.dart';
import 'package:flutter_tdd/core/errors/failures.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/models/model_to_domain/model_to_domain.dart';
import 'package:flutter_tdd/features/user/base/data/data_sources/base_data_sources.dart';
import 'package:flutter_tdd/features/user/base/domain/entities/logout_params.dart';
import 'package:flutter_tdd/features/user/base/domain/models/lang_domain_model.dart';
import 'package:flutter_tdd/features/user/base/domain/repository/base_repository.dart';
import 'package:flutter_tdd/features/user/products/domain/models/merchant_shop_model.dart';
import 'package:injectable/injectable.dart';

import '../../domain/models/country_domain_model.dart';

@Injectable(as: BaseRepository)
class ImplBaseRepository extends BaseRepository with ModelToDomain {
  var dataSources = getIt<BaseDataSources>();

  @override
  Future<Either<Failure, bool>> logOut(LogoutParams params) async {
    return await dataSources.logOut(params);
  }

  @override
  Future<Either<Failure, List<MerchantShopModel>>> getFollowing(
      bool params) async {
    var result = await dataSources.getFollowing(params);
    return toDomainResultList(result);
  }

  @override
  Future<Either<Failure, List<LangDomainModel>>> getLanguages(
      bool params) async {
    var result = await dataSources.getLanguages(params);
    return toDomainResultList(result);
  }

  @override
  Future<Either<Failure, List<CountryDomainModel>>> getAvailableCountry() async {
    var result = await dataSources.getAvailableCountry();
    return toDomainResultList(result);
  }

  @override
  Future<Either<Failure, String>> getCurrency() async {
    return await dataSources.getCurrency();
  }
}
