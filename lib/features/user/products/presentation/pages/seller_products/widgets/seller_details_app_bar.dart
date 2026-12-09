part of 'seller_products_widgets_imports.dart';

class SellerDetailsAppBar extends StatelessWidget {
  final SellerProductsController controller;

  const SellerDetailsAppBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericBloc<Shop?>, GenericState<Shop?>>(
      bloc: controller.shopCubit,
      builder: (context, state) {
        final shop = state.data;
        final showInStoreBanner =
            shop == null || shop.supportsInStoreShopping;
        return SliverAppBar(
      backgroundColor: context.colors.white,
      pinned: true,
      elevation: 0,
      automaticallyImplyLeading: true,
      leading: const BackButton(color: Colors.black),
      actions: [
        if (shop?.id != null)
          IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () => controller.onShareShop(context),
          ),
      ],
      title: Text(
        shop?.name ?? "",
        style: AppTextStyle.s20_w700(color: context.colors.black),
      ),
      expandedHeight: showInStoreBanner ? 570 : 496,
      flexibleSpace: FlexibleSpaceBar(
        background: Padding(
          padding: EdgeInsets.only(
              top: MediaQuery
                  .paddingOf(context)
                  .top + kToolbarHeight,
              left: 16,
              right: 16),
          child: shop != null
              ? SellerCardWidget(
                  shop: shop.toShopCardDomainModel(),
                  openImage: true,
                )
              : const SellerCardShimmerWidget(),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(showInStoreBanner ? 250 : 190),
        child: Container(
          color: context.colors.white,
          child: Column(
            children: [
              Gaps.vGap10,
              Padding(
                padding: Dimens.paddingHorizontal15PX,
                child: shop == null
                    ? const InStoreShoppingBannerShimmerWidget()
                    : shop.supportsInStoreShopping
                        ? Opacity(
                            opacity: shop.nearbyInStoreShop ? 1 : 0.5,
                            child: SellerInStoreShoppingBanner(
                              onTap: shop.nearbyInStoreShop
                                  ? () {
                                      controller
                                          .routeToInstoreShopping(context);
                                    }
                                  : null,
                              storeName: shop.name ?? "",
                              image: shop.logo ?? "",
                            ),
                          )
                        : const SizedBox.shrink(),
              ),
              // BlocBuilder<GenericBloc<Shop?>, GenericState<Shop?>>(
              //   bloc: controller.shopCubit,
              //   builder: (context, state) {
              //     return Visibility(
              //         visible: state.data != null,
              //         replacement: BuildShimmerItem(
              //           child: Container(
              //             width: 230,
              //             height: 52,
              //             decoration: BoxDecoration(
              //               borderRadius: Dimens.borderRadius40PX
              //             ),
              //           ),
              //         ),
              //         child: DefaultButton(
              //           title: tr('inStoreShopping'),
              //           margin: const EdgeInsets.symmetric(horizontal: 18),
              //           width: 230,
              //           fontSize: 14,
              //           onTap: () =>
              //               controller.routeToInstoreShopping(context),
              //         ));
              //   },
              // ),
              Gaps.vGap10,
              SellerPageProductsSectionWidget(
                controller: controller,
              ),
              Gaps.vGap12,
              BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
                bloc: controller.refreshCategories,
                builder: (context, state) {
                  if (!state.data) {
                    return const SellerCategoriesShimmerWidget();
                  }
                  return Visibility(
                    visible: controller
                        .categoriesPagingController.itemList
                        ?.isNotEmpty ==
                        true,
                    child: SellerPageCategoriesWidget(
                      controller: controller,
                    ),
                  );
                },
              ),
              Gaps.vGap12,
              SellerProductsSearchFieldWidget(
                controller: controller,
              ),
              Gaps.vGap10,
            ],
          ),
        ),
      ),
    );
      },
    );
  }
}
