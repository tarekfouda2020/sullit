// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_ShopDataModel _$$_ShopDataModelFromJson(Map<String, dynamic> json) =>
    _$_ShopDataModel(
      shop: ShopModel.fromJson(json['shop'] as Map<String, dynamic>),
      nearbyInStoreShop: json['nearby_in_store_shop'] as bool?,
    );

Map<String, dynamic> _$$_ShopDataModelToJson(_$_ShopDataModel instance) =>
    <String, dynamic>{
      'shop': instance.shop.toJson(),
      'nearby_in_store_shop': instance.nearbyInStoreShop,
    };

_$_ShopModel _$$_ShopModelFromJson(Map<String, dynamic> json) => _$_ShopModel(
      id: (json['id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      hasBranches: json['has_branches'] as bool?,
      supportsInStoreShopping: json['supports_in_store_shopping'] as bool?,
      nearbyInStoreShop: json['nearby_in_store_shop'] as bool?,
      shopType: json['type'] as String,
      shopTypeLabel: json['type_label'] as String,
      isOpen: json['is_open'] as bool?,
      name: json['name'] as String,
      sliders:
          (json['sliders'] as List<dynamic>?)?.map((e) => e as String).toList(),
      insuranceCompanies: (json['insurance_companies'] as List<dynamic>?)
          ?.map(
              (e) => InsuranceCompanyModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      title: json['title'] as String?,
      description: json['description'] as String?,
      logo: json['logo'] as String,
      packageInvalidAt: json['package_invalid_at'] as String,
      address: json['address'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      facebook: json['facebook'] as String?,
      google: json['google'] as String?,
      twitter: json['twitter'] as String?,
      instagram: json['instagram'] as String?,
      youtube: json['youtube'] as String?,
      rating: (json['rating'] as num).toDouble(),
      follow: json['follow'] as bool,
      pickup: json['pickup'] == null
          ? null
          : ShopPickupModel.fromJson(json['pickup'] as Map<String, dynamic>),
      workingHours: (json['working_hours'] as List<dynamic>?)
          ?.map((e) => WorkingHoursModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$_ShopModelToJson(_$_ShopModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'has_branches': instance.hasBranches,
      'supports_in_store_shopping': instance.supportsInStoreShopping,
      'nearby_in_store_shop': instance.nearbyInStoreShop,
      'type': instance.shopType,
      'type_label': instance.shopTypeLabel,
      'is_open': instance.isOpen,
      'name': instance.name,
      'sliders': instance.sliders,
      'insurance_companies':
          instance.insuranceCompanies?.map((e) => e.toJson()).toList(),
      'title': instance.title,
      'description': instance.description,
      'logo': instance.logo,
      'package_invalid_at': instance.packageInvalidAt,
      'address': instance.address,
      'email': instance.email,
      'phone': instance.phone,
      'facebook': instance.facebook,
      'google': instance.google,
      'twitter': instance.twitter,
      'instagram': instance.instagram,
      'youtube': instance.youtube,
      'rating': instance.rating,
      'follow': instance.follow,
      'pickup': instance.pickup?.toJson(),
      'working_hours': instance.workingHours?.map((e) => e.toJson()).toList(),
    };

_$_WorkingHoursModel _$$_WorkingHoursModelFromJson(Map<String, dynamic> json) =>
    _$_WorkingHoursModel(
      id: (json['id'] as num).toInt(),
      dayOfWeek: (json['day_of_week'] as num).toInt(),
      dayLabel: json['day_label'] as String,
      openTime: json['open_time'] as String,
      closeTime: json['close_time'] as String,
      isClosed: json['is_closed'] as bool,
    );

Map<String, dynamic> _$$_WorkingHoursModelToJson(
        _$_WorkingHoursModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'day_of_week': instance.dayOfWeek,
      'day_label': instance.dayLabel,
      'open_time': instance.openTime,
      'close_time': instance.closeTime,
      'is_closed': instance.isClosed,
    };

_$_ShopPickupModel _$$_ShopPickupModelFromJson(Map<String, dynamic> json) =>
    _$_ShopPickupModel(
      id: (json['id'] as num).toInt(),
      address: json['address'] as String,
      postalCode: json['postal_code'] as String,
      phone: json['phone'] as String,
      lat: (json['lat'] as num).toDouble(),
      lang: (json['lang'] as num).toDouble(),
    );

Map<String, dynamic> _$$_ShopPickupModelToJson(_$_ShopPickupModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'address': instance.address,
      'postal_code': instance.postalCode,
      'phone': instance.phone,
      'lat': instance.lat,
      'lang': instance.lang,
    };

_$_ShopCategoryModel _$$_ShopCategoryModelFromJson(Map<String, dynamic> json) =>
    _$_ShopCategoryModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      icon: json['icon'] as String,
      slug: json['slug'] as String,
      description: json['description'] as String?,
      metaTitle: json['meta_title'] as String?,
      metaDescription: json['meta_description'] as String?,
    );

Map<String, dynamic> _$$_ShopCategoryModelToJson(
        _$_ShopCategoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
      'slug': instance.slug,
      'description': instance.description,
      'meta_title': instance.metaTitle,
      'meta_description': instance.metaDescription,
    };
