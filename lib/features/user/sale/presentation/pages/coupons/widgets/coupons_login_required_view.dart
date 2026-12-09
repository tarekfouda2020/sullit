part of 'coupons_widgets_imports.dart';

class CouponsLoginRequiredView extends StatelessWidget {
  final HomeController homeController;

  const CouponsLoginRequiredView({super.key, required this.homeController});

  void _onBack() {
    homeController.tabController.animateTo(0);
    homeController.homeTabCubit.onUpdateData(0);
  }

  void _onContinue(BuildContext context) {
    AutoRouter.of(context).push(const LoginRoute());
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(cardColor: context.colors.white),
      child: CupertinoAlertDialog(
        title: Text(
          tr('loginToContinue'),
          style: TextStyle(color: context.colors.black),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: _onBack,
            child: Text(
              tr('comeBack'),
              style: const TextStyle(fontSize: 12, color: Colors.black),
            ),
          ),
          CupertinoDialogAction(
            onPressed: () => _onContinue(context),
            child: Text(
              tr('continue'),
              style: const TextStyle(fontSize: 12, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
