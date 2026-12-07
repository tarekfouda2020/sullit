part of 'home_main_widgets_imports.dart';

class VipBannerWidget extends StatelessWidget {
  final HomeMainController controller;
  final bool onTop;

  const VipBannerWidget({
    super.key,
    required this.controller,
    required this.onTop,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
      bloc: controller.vipBannerClosedCubit,
      builder: (context, state) {
        if (state.data) return const SizedBox.shrink();
        return Stack(
          children: [
            GestureDetector(
              onTap: () => controller.onPressSeeOffers(context),
              child: Container(
                width: double.infinity,
                color: context.colors.customBackground,
                padding: EdgeInsetsDirectional.fromSTEB(
                  20,
                  onTop ? 10 : 5,
                  20,
                  onTop ? 10 : 37,
                ),
                child: Image.asset(Res.vipBanner),
              ),
            ),
            // Close icon only on the top (floating) banner.
            if (onTop)
              PositionedDirectional(
                top: 0,
                end: 0,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => controller.onCloseVipBanner(),
                  // Outer padding enlarges the tap area; the circle stays small.
                  child: Padding(
                    padding: Dimens.paddingAll10PX,
                    child: Container(
                      padding: Dimens.paddingAll5PX,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.colors.white,
                        border: Border.all(color: context.colors.greyWhite),
                        boxShadow: [
                          BoxShadow(
                            color: context.colors.black.withValues(alpha: 0.12),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.close_rounded,
                        size: 14,
                        color: context.colors.redAccent,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
