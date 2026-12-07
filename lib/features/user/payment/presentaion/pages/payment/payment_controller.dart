// ignore_for_file: use_build_context_synchronously

part of 'payment_imports.dart';

class PaymentController {
  late final WebViewController webController;
  late final bool orderPaymentFromHome;
  late final bool orderPaymentFromInstore;

  int combinedOrderId = 0;

  bool _hasPaymnetDone = false;

  void init(
    String initialUrl,
    BuildContext context, {
    bool orderPayFromHome = false,
    bool orderPayFromInstore = false,
  }) {
    orderPaymentFromHome = orderPayFromHome;
    orderPaymentFromInstore = orderPayFromInstore;
    webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(_navigationDelegate(context))
      ..clearCache()
      ..clearLocalStorage()
      ..loadRequest(Uri.parse(initialUrl));
  }

  NavigationDelegate _navigationDelegate(BuildContext context) {
    if(Platform.isIOS){
      return NavigationDelegate(
        onNavigationRequest: (NavigationRequest request) {
          handleUrlChange(context, request.url);
          return NavigationDecision.navigate;
        },
      );
    }else{
      return NavigationDelegate(
        onPageStarted: (url) {
          handleUrlChange(context, url);
        },
      );
    }
  }

  Future<void> handleUrlChange(BuildContext context, String url) async{
    log("====>>>---- $url ----<<<<====");
   if (url.contains('Fail')) {
      CustomToast.showSimpleToast(
        msg: tr("paymentFailed"),
        type: ToastType.error,
      );
      // popForced: PopScope(canPop: false) blocks normal pop()
      AutoRouter.of(context).popForced();
    } else if (url.contains('success-payment')) {
     log("====>>>----  success payment $url ----<<<<====");
     if (url.contains("combined_order_id")) {
       combinedOrderId = int.parse(url.split('combined_order_id=').last);
       if (orderPaymentFromInstore) {
         AutoRouter.of(context).push(
           InstoreConfirmBuyingRoute(combinedId: combinedOrderId),
         );
       } else {
         AutoRouter.of(context).push(
           CartConfirmBuyingRoute(
             combinedId: combinedOrderId,
             paymentFromHome: orderPaymentFromHome,
           ),
         );
       }
     }else{
       // success url fires twice (stripe redirect + success page): pop once only
       if (_hasPaymnetDone) return;
       // if(Platform.isIOS){
       //  await Future.delayed(const Duration(seconds: 3));
       // }
       CustomToast.showSimpleToast(
         msg: tr('paymentDone'),
         type: ToastType.success,
       );
       _hasPaymnetDone = true;
       AutoRouter.of(context).popForced(true);
     }





    }
  }



  void showConfirmPopDialog(BuildContext context){
   showDialog(context: context, builder: (context) {
     return  ConfirmLeavingDialogWidget(controller: this);
   },);
  }

  void onPressBack(BuildContext context){
    if(_hasPaymnetDone){
      CustomToast.showSimpleToast(
        msg: tr('paymentDone'),
        type: ToastType.success,
      );
      AutoRouter.of(context).popForced(true);
    }else{
      AutoRouter.of(context).pushAndPopUntil(
        HomeRoute(index: 0),
        predicate: (route) => route.settings.name == HomeRoute.name,
      );
      CustomToast.showSimpleToast(
        msg: tr("payment_not_completed"),
        type: ToastType.error,
      );
    }

  }


  void onPressStay(BuildContext context){
    Navigator.pop(context);
  }



  void onPressLeave(BuildContext context){
   AutoRouter.of(context).pushAndPopUntil(
      HomeRoute(index: 0),
     predicate: (route) => route.settings.name == HomeRoute.name,
   );
  }



}

