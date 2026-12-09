import 'package:flutter_tdd/core/models/api_model/base_api_model.dart';
import 'package:flutter_tdd/features/user/pharmacies/data/models/insurance_company_model/insurance_company_model.dart';
import 'package:flutter_tdd/features/user/products/domain/models/shop.dart';
import 'package:flutter_tdd/features/user/products/domain/models/shop_category.dart';
import 'package:flutter_tdd/features/user/products/domain/models/shop_pickup.dart';
import 'package:flutter_tdd/features/user/products/domain/models/working_hours.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shop_model.freezed.dart';

part 'shop_model.g.dart';

@freezed
@immutable
class ShopDataModel extends BaseApiModel<Shop> with _$ShopDataModel {
  const ShopDataModel._();

  @JsonSerializable(explicitToJson: true)
  const factory ShopDataModel({
    required ShopModel shop,
    @JsonKey(name: 'nearby_in_store_shop') bool? nearbyInStoreShop,
  }) = _ShopDataModel;

  factory ShopDataModel.fromJson(Map<String, dynamic> json) =>
      _$ShopDataModelFromJson(json);

  @override
  Shop toDomainModel() {
    return Shop(
      id: shop.id,
      isOpen: shop.isOpen,
      userId: shop.userId,
      name: shop.name,
      logo: shop.logo,
      rating: shop.rating,
      description: shop.description,
      title: shop.title,
      address: shop.address,
      packageInvalidAt: shop.packageInvalidAt,
      email: shop.email,
      phone: shop.phone,
      facebook: shop.facebook,
      google: shop.google,
      instagram: shop.instagram,
      twitter: shop.twitter,
      youtube: shop.youtube,
      follow: shop.follow,
      sliders: shop.sliders,
      shopType: shop.shopType,
      supportsInStoreShopping: shop.supportsInStoreShopping ?? false,
      hasBranches: shop.hasBranches,
      insuranceCompanies:
          shop.insuranceCompanies?.map((e) => e.toDomainModel()).toList(),
      pickUp: shop.pickup?.toDomainModel(),
      workingHours: shop.workingHours?.map((e) => e.toDomainModel()).toList(),
      nearbyInStoreShop: nearbyInStoreShop ?? false,
    );
  }
}

@freezed
@immutable
class ShopModel extends BaseApiModel<Shop> with _$ShopModel {
  const ShopModel._();

  @JsonSerializable(explicitToJson: true)
  const factory ShopModel({
    required int id,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'has_branches')  bool? hasBranches,
    @JsonKey(name: 'supports_in_store_shopping')  bool? supportsInStoreShopping,
    @JsonKey(name: 'nearby_in_store_shop')  bool? nearbyInStoreShop,
    @JsonKey(name: 'type') required String shopType,
    @JsonKey(name: 'type_label') required String shopTypeLabel,
    @JsonKey(name: 'is_open')  bool? isOpen,
    required String name,
    List<String>? sliders,
    @JsonKey(name: 'insurance_companies')
    List<InsuranceCompanyModel>? insuranceCompanies,
    String? title,
    String? description,
    required String logo,
    @JsonKey(name: 'package_invalid_at') required String packageInvalidAt,
    String? address,
    required String? email,
    required String? phone,
    required String? facebook,
    required String? google,
    required String? twitter,
    required String? instagram,
    required String? youtube,
    required double rating,
    required bool follow,
    ShopPickupModel? pickup,
    @JsonKey(name: 'working_hours') List<WorkingHoursModel>? workingHours,
  }) = _ShopModel;

  factory ShopModel.fromJson(Map<String, dynamic> json) =>
      _$ShopModelFromJson(json);


  @override
  Shop toDomainModel() {
    return Shop(
      id: id,
      isOpen: isOpen,
      userId: userId,
      name: name,
      logo: logo,
      rating: rating,
      description: description,
      title: title,
      address: address,
      packageInvalidAt: packageInvalidAt,
      email: email,
      phone: phone,
      facebook: facebook,
      google: google,
      instagram: instagram,
      twitter: twitter,
      youtube: youtube,
      follow: follow,
      sliders: sliders,
      shopType: shopType,
      supportsInStoreShopping: supportsInStoreShopping ?? false,
      hasBranches: hasBranches,
      insuranceCompanies:
          insuranceCompanies?.map((e) => e.toDomainModel()).toList(),
      pickUp: pickup?.toDomainModel(),
      workingHours: workingHours?.map((e) => e.toDomainModel()).toList(),
      nearbyInStoreShop: nearbyInStoreShop ?? false,
    );
  }
}

@freezed
@immutable
class WorkingHoursModel extends BaseApiModel<WorkingHours>
    with _$WorkingHoursModel {
  const WorkingHoursModel._();

  @JsonSerializable(explicitToJson: true)
  const factory WorkingHoursModel({
    required int id,
    @JsonKey(name: 'day_of_week') required int dayOfWeek,
    @JsonKey(name: 'day_label') required String dayLabel,
    @JsonKey(name: 'open_time') required String openTime,
    @JsonKey(name: 'close_time') required String closeTime,
    @JsonKey(name: 'is_closed') required bool isClosed,
  }) = _WorkingHoursModel;

  factory WorkingHoursModel.fromJson(Map<String, dynamic> json) =>
      _$WorkingHoursModelFromJson(json);

  @override
  WorkingHours toDomainModel() {
    return WorkingHours(
      id: id,
      dayOfWeek: dayOfWeek,
      dayLabel: dayLabel,
      openTime: openTime,
      closeTime: closeTime,
      isClosed: isClosed,
    );
  }
}

@freezed
@immutable
class ShopPickupModel extends BaseApiModel<ShopPickup> with _$ShopPickupModel {
  const ShopPickupModel._();

  @JsonSerializable(explicitToJson: true)
  const factory ShopPickupModel({
    required int id,
    required String address,
    @JsonKey(name: 'postal_code') required String postalCode,
    required String phone,
    required double lat,
    required double lang,
  }) = _ShopPickupModel;

  factory ShopPickupModel.fromJson(Map<String, dynamic> json) =>
      _$ShopPickupModelFromJson(json);

  @override
  ShopPickup toDomainModel() {
    return ShopPickup(
      id: id,
      address: address,
      postalCode: postalCode,
      phone: phone,
      lat: lat,
      lang: lang,
    );
  }
}

@freezed
@immutable
class ShopCategoryModel extends BaseApiModel<ShopCategory>
    with _$ShopCategoryModel {
  const ShopCategoryModel._();

  @JsonSerializable(explicitToJson: true)
  const factory ShopCategoryModel({
    required int id,
    required String name,
    required String icon,
    required String slug,
    String? description,
    @JsonKey(name: "meta_title") String? metaTitle,
    @JsonKey(name: "meta_description") String? metaDescription,
  }) = _ShopCategoryModel;

  factory ShopCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ShopCategoryModelFromJson(json);

  @override
  ShopCategory toDomainModel() {
    return ShopCategory(
      id: id,
      name: name,
      icon: icon,
      slug: slug,
      description: description ?? "",
      metaDescription: metaDescription ?? "",
      metaTitle: metaTitle ?? "",
    );
  }
}
