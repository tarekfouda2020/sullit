import 'dart:io';
import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:dartz/dartz.dart' as item;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/extensions/language_extension.dart';
import 'package:flutter_tdd/core/helpers/custom_toast.dart';
import 'package:flutter_tdd/features/user/cart/domain/entities/get_cart_items_params.dart';
import 'package:flutter_tdd/features/user/products/domain/models/shop_card_domain_model.dart';
import 'package:flutter_tdd/features/user/purchasing/domain/models/orders_list_domain_model.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/extensions/file_extension.dart';
import 'package:flutter_tdd/core/helpers/date_time_helper.dart';
import 'package:flutter_tdd/core/helpers/lang_code_helper.dart';
import 'package:flutter_tdd/core/localization/localization_methods.dart';
import 'package:flutter_tdd/core/models/domain_models/brand_domain_model.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/custom_prescription_file_card_widget.dart';
import 'package:flutter_tdd/core/widgets/DefaultButton.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/core/widgets/build_shimmer_item.dart';
import 'package:flutter_tdd/core/widgets/custom_decoration.dart';
import 'package:flutter_tdd/core/widgets/custom_radio_widget.dart';
import 'package:flutter_tdd/core/widgets/custom_refresh_indicator_widget.dart';
import 'package:flutter_tdd/core/widgets/multi_drop_down/bottom_sheet/bottom_sheet_header_widget.dart';
import 'package:flutter_tdd/core/widgets/pharm_slogan_banner_widget.dart';
import 'package:flutter_tdd/core/widgets/seller_card_widget.dart';
import 'package:flutter_tdd/features/user/pharmacies/domain/models/saved_prescription_model.dart';
import 'package:flutter_tdd/features/user/base/presentation/manager/count_cubit/count_cubit.dart';
import 'package:flutter_tdd/features/user/category/domain/models/category.dart';
import 'package:flutter_tdd/features/user/products/domain/models/banner_domain_model.dart';
import 'package:flutter_tdd/features/user/products/domain/models/home_domain_model.dart';
import 'package:flutter_tdd/features/user/products/domain/models/popular_products_domain_model.dart';
import 'package:flutter_tdd/features/user/products/domain/models/product.dart';
import 'package:flutter_tdd/features/user/products/domain/models/product_card.dart';
import 'package:flutter_tdd/features/user/products/domain/models/product_sections.dart';
import 'package:flutter_tdd/features/user/products/domain/models/merchant_shop_model.dart';
import 'package:flutter_tdd/features/user/products/domain/models/shop.dart';
import 'package:flutter_tdd/features/user/products/domain/models/slider_domain_model.dart';
import 'package:flutter_tdd/features/user/products/presentation/pages/home_main/home_main_imports.dart';
import 'package:flutter_tdd/features/user/products/presentation/widgets/build_product_item.dart';
import 'package:flutter_tdd/features/user/products/presentation/widgets/build_product_item_shimmer.dart';
import 'package:flutter_tdd/features/user/purchasing/domain/models/orders.dart';
import 'package:flutter_tdd/features/user/sale/domain/entities/timer_entity.dart';
import 'package:flutter_tdd/features/user/sale/domain/models/flash_sale.dart';
import 'package:flutter_tdd/res.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../../general/auth/presentation/manager/user_cubit/user_cubit.dart';
import '../../../../../category/presentation/pages/brands/widgets/brands_widgets_imports.dart';
import 'package:flutter_tdd/features/user/sale/domain/entities/sale_tab_type.dart';
import 'package:flutter_tdd/core/extensions/auth_extension.dart';

import '../../../../data/models/shop_card_model/shop_card_model.dart';

part 'build_best_rated.dart';

part 'build_new_arrivals.dart';

part 'build_banners.dart';

part 'build_custom_timer.dart';

part 'build_best_selling_products.dart';

part 'build_custom_header_title.dart';

part 'build_deals.dart';

part 'build_deals_item.dart';

part 'build_featured_products.dart';

part 'build_header_title.dart';

part 'build_home_main_app_bar.dart';

part 'build_home_new_products.dart';

part 'build_home_swiper.dart';

part 'build_home_view.dart';

part 'build_loading_home_view.dart';

part 'build_popular_item.dart';

part 'build_popular_products.dart';

part 'build_top_brand_item.dart';

part 'build_top_brands.dart';

part 'build_top_categories.dart';

part 'build_top_category_item.dart';

part 'build_header_icon.dart';

part 'build_discount_msg.dart';

part 'advantages_widget.dart';

part 'categories_header_widget.dart';

part 'vip_offers_widget.dart';

part 'vip_banner_widget.dart';

part 'deals_count_down_widget.dart';

part 'vip_offers_form_widget.dart';

part 'new_arrival_offers_form_widget.dart';

part 'product_sections_form_widget.dart';

part 'on_sale_offers_form_widget.dart';

part 'best_rated_offers_form_widget.dart';

part 'build_header_title_shimmer_widget.dart';

part 'build_home_main_offers_shimmer_widget.dart';

part 'brands_from_widget.dart';

part 'sellers_section_widget.dart';

part 'track_seller_order_widget.dart';

part 'build_top_sellers.dart';

part 'build_top_sellers_item.dart';

part 'current_order_widget.dart';

part 'pahrmacy_home_section_widget.dart';

part 'pharmacy_advantages_widget.dart';

part 'home_Pharmacies_widget.dart';

part 'attach_prescription_sheet_widget.dart';

part 'saved_prescriptions_bottom_sheet_widget.dart';

part 'saved_prescription_item_widget.dart';

part 'in_store_shopping_banner.dart';

part 'in_store_shopping_banner_shimmer_widget.dart';

part 'category_card_widget.dart';

part 'restaurant_card_widget.dart';

part 'shop_type_short_cuts_widget.dart';

part 'restaurant_item_widget.dart';

part 'seller_card_section_widget.dart';

part 'ai_and_price_finder_card_widget.dart';

part 'ai_and_price_finder_item_card_widget.dart';

part 'continue_shopping_widget.dart';

part 'your_orders_widget.dart';

part'vip_member_ship_item_widget.dart';

part'search_product_field.dart';