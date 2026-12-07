// ignore_for_file: use_build_context_synchronously

part of 'cart_imports.dart';

class CartController {
  GenericBloc<CartDomainModel> get cartItemsBloc =>
      getIt<CartHelper>().cartItemsBloc;

  final CartNavigateHelper navigateHelper = getIt<CartNavigateHelper>();

  Key paymentViewKey = UniqueKey();
  Key confirmationViewKey = UniqueKey();

  final ValueNotifier<bool> isSharing = ValueNotifier(false);

  Future<void> shareCart(BuildContext context) async {
    isSharing.value = true;
    await getIt<CartHelper>().shareCart(context);
    isSharing.value = false;
  }

  CartController() {
    getIt<CartNavigateHelper>().initData();
    cartItemsBloc.onUpdateToInitState(CartDomainModel());
    getCartItems();
  }

  Future<void> getCartItems({bool refresh = true}) async {
    // if(cartItemsBloc.state.data.items == null){
    //
    // }
    await getIt<CartHelper>().getCartItems(refresh: refresh);
  }

  Future<void> deleteItemFromCart(
      BuildContext context, GeneralCartItem cartItem) async {
    getIt<LoadingHelper>().showLoadingDialog();
    var data = await getIt<CartHelper>().deleteItemFromCart(context, cartItem);
    if (data) {
      num newSubTotal =
          cartItemsBloc.state.data.calculableTotal! - cartItem.calculableTotal;
      cartItemsBloc.state.data.calculableTotal = newSubTotal;
      // cartItemsBloc.state.data.items!.remove(cartItem);
      cartItemsBloc.state.data.minimumStatus =
          newSubTotal > (cartItemsBloc.state.data.minimumAmount ?? 0);
      cartItemsBloc.onUpdateData(cartItemsBloc.state.data);
      updateCartCount(context);
      await getCartItems(refresh: true);
      getIt<LoadingHelper>().dismissDialog();
      if (cartItemsBloc.state.data.items == null ||
          (cartItemsBloc.state.data.items ?? []).isEmpty) {
        getIt<CartNavigateHelper>().initData();
        getIt<CartHelper>().updateCartCount(context, 0);
        CustomToast.showSimpleToast(
            msg: "Your cart has been cleared successfully.",
            type: ToastType.success);
        AutoRouter.of(context).pop();
        return;
      }
      getIt<CartHelper>()
          .updateCartCountWithCart(context, cartItemsBloc.state.data);
      // var cartCount = countCubit.cartCount - 1;
      CustomToast.showSimpleToast(
          msg: tr('itemDeleted'), type: ToastType.success);
      // getCartItems();
    } else {
      getIt<LoadingHelper>().dismissDialog();
    }
  }

  Future<bool> onIncreaseCart(
      BuildContext context, GeneralCartItem cartItem, int newQty) async {
    final success =
        await getIt<CartHelper>().updateCartItem(newQty, cartItem.id);
    if (success != null) {
      cartItem.quantity = newQty;
      cartItemsBloc.onUpdateData(success);
      updateCartCount(context);
      FacebookEventsHelper.instance
          .productAddToCart(id: cartItem.productId, price: cartItem.price);
      return true;
    } else {
      return false;
    }
  }

  void whileOnIncreaseCount(BuildContext context, GeneralCartItem cartItem,
      String value, GenericBloc<int> qntCubit) {
    bool canIncrease = (qntCubit.state.data < cartItem.stockQty) || cartItem.isFresh;
    if (canIncrease) {
      var newQty = qntCubit.state.data + 1;
      qntCubit.onUpdateData(newQty);
      DebounceHelper.instance.startSearch(
          value: value,
          milliseconds: AppConstants.instance.debounceTimeInBackGround,
          onSearch: (val) async {
            var result = await onIncreaseCart(context, cartItem, newQty);
            // if(result==false){
            if (!result) {
              qntCubit.onUpdateData(cartItem.quantity);
            }
          });
    } else {
      CustomToast.showSimpleToast(
        msg: '${tr("only")} ${cartItem.stockQty} ${tr("availableStock")}',
      );
    }
  }

  Future<bool> onDecreaseCart(
      BuildContext context, GeneralCartItem cartItem, int newQty) async {
    final success =
        await getIt<CartHelper>().updateCartItem(newQty, cartItem.id);
    if (success != null) {
      cartItem.quantity = newQty;
      cartItemsBloc.onUpdateData(success);
      updateCartCount(context);
      return true;
    } else {
      CustomToast.showSimpleToast(
        msg: "can't reduce product quantity",
      );
      return false;
    }
  }

  void whileOnDecreaseCount(BuildContext context, GeneralCartItem cartItem,
      String value, GenericBloc<int> qntCubit) {
    var qnt = qntCubit.state.data;
    if (qnt > 1) {
      var newQty = qnt - 1;
      qntCubit.onUpdateData(newQty);
      DebounceHelper.instance.startSearch(
          value: value,
          milliseconds: AppConstants.instance.debounceTimeInBackGround,
          onSearch: (val) async {
            var result = await onDecreaseCart(context, cartItem, newQty);
            if (!result) {
              qntCubit.onUpdateData(cartItem.quantity);
            }
          });
    } else {
      deleteItemFromCart(context, cartItem);
      return;
    }
  }

  void navigateToShipping(BuildContext context) {
    bool auth = context.isAuth;
    if (auth) {
      final cartData = cartItemsBloc.state.data;
      if ((cartData.minAmountSellers ?? []).isNotEmpty) {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (ctx) => CartMinAmountBottomSheet(
            controller: this,
            minAmountSellers: cartData.minAmountSellers!,
          ),
        );
        return;
      }
      if (cartData.minimumStatus == false) {
        CustomToast.showSimpleToast(msg: cartData.minimumAmountMsg!);
        return;
      }
      if ((cartData.items ?? []).isNotEmpty) {
        getIt<CartNavigateHelper>()
            .setStep(CartNavigateHelper.shippingStepIndex, force: true);
      } else {
        CustomToast.showSimpleToast(msg: tr('cartIsEmpty'));
        return;
      }
    } else {
      CustomToast.showAuthDialog(context);
    }
  }

  void showClearDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return BuildDeleteDialog(
          onPressConfirm: () => clearCart(context),
          content: tr("want_to_clear_your_cart"),
        );
      },
    );
  }

  Future<void> clearCart(BuildContext context) async {
    var params = await _deleteParams();
    await ClearCart().call(params).then((value) async {
      CustomToast.showSimpleToast(
          msg: "Your cart has been cleared successfully.",
          type: ToastType.success);
      getIt<CartNavigateHelper>().initData();
      cartItemsBloc.state.data.items!.clear();
      cartItemsBloc.onUpdateData(cartItemsBloc.state.data);
      var countCubit = context.read<CountCubit>().state;
      context.read<CountCubit>().onUpdateCount(0, countCubit.discount);
      getIt<Utilities>().popManyTimes(context, 2);
    });
  }

  void updateCartCount(BuildContext context) {
    var allItemsCount = cartItemsBloc.state.data.items!.fold<int>(
      0,
      (previousValue, element) => previousValue + element.quantity,
    );
    var countCubit = context.read<CountCubit>().state;
    context
        .read<CountCubit>()
        .onUpdateCount(allItemsCount, countCubit.discount);
  }

  void onStepChanged(int step) {
    if (step == CartNavigateHelper.paymentStepIndex) {
      refreshPaymentView();
    } else if (step == CartNavigateHelper.confirmationStepIndex) {
      refreshConfirmationView();
    }
  }

  void refreshPaymentView() {
    paymentViewKey = UniqueKey();
  }

  void refreshConfirmationView() {
    confirmationViewKey = UniqueKey();
  }

  domain_shipping.Shipping? get paymentShipping =>
      getIt<CartNavigateHelper>().cartCheckOutPageData.orderSummaryCheckOut;

  OrderSummaryDomainModel? get confirmationSummary =>
      getIt<CartNavigateHelper>().confirmationSummary;

  int? get confirmationCombinedId =>
      getIt<CartNavigateHelper>().confirmationCombinedId;

  Future<CartParams> _cartParams() async {
    return CartParams(
      macAddress: await getIt<GetDeviceId>().deviceId ?? "",
      refresh: false,
    );
  }

  Future<ClearCartParams> _deleteParams({int? sellerId}) async {
    return ClearCartParams(
        macAddress: await getIt<GetDeviceId>().deviceId ?? "",
        sellerId: sellerId);
  }

  bool onPressBack() {
    if (navigateHelper.currentStep > CartNavigateHelper.cartStepIndex &&
        navigateHelper.currentStep < CartNavigateHelper.confirmationStepIndex) {
      navigateHelper.backOneStep();
      return false;
    }
    return true;
  }

  Future<void> clearSellerItems(BuildContext context, int sellerId) async {
    var params = await _deleteParams(sellerId: sellerId);
    getIt<LoadingHelper>().showLoadingDialog();
    var result = await ClearCart().call(params);
    if (result == "success") {
      getCartItems(refresh: true);
      CustomToast.showSimpleToast(
          msg: "Seller items cleared successfully.", type: ToastType.success);
      Navigator.pop(context);
    }
    getIt<LoadingHelper>().dismissDialog();

    if (cartItemsBloc.state.data.items == null ||
        (cartItemsBloc.state.data.items ?? []).isEmpty) {
      Navigator.pop(context);
    }
  }

  void navigateToSeller(BuildContext context, int shopId,int shopUserId) {
    Navigator.pop(context);
    AutoRouter.of(context)
        .push(SellerProductsPageRoute(shopId: shopId, fromCart: true, shopUserId:shopUserId ));
  }

  Future<UpdateCartItemParams> _updateCartItemParams(int qty, int id) async {
    return UpdateCartItemParams(
      macAddress: await getIt<GetDeviceId>().deviceId,
      qty: qty,
      id: id,
    );
  }
}
