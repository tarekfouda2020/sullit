part of 'delivery_widgets_imports.dart';

class BuildDeliveryProductItem extends StatelessWidget {
  final GeneralCartItem cartItem;

  const BuildDeliveryProductItem({Key? key, required this.cartItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Dimens.paddingAll10PX,
      margin: Dimens.paddingVertical5PX,
      decoration: const CustomDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CachedImage(
            borderRadius: Dimens.borderRadius10PX,
            url: cartItem.thumbnailImage,
            height: 60.r,
            width: 60.r,
          ),
          Gaps.hGap12,
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: cartItem.name,
                    style: AppTextStyle.s14_w400(color: context.colors.black),
                    children: [
                      const TextSpan(text: "  "),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: DirhamPrice(
                          amount: getPrice(),
                          flexibleAmount: false,
                          textStyle: AppTextStyle.s14_w600(
                              color: context.colors.primary),
                        ),
                      ),
                    ],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Gaps.vGap12,
                Row(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text("${tr("total")} :", style: AppTextStyle.s14_w400(color: context.colors.black)),
                    DirhamPrice(
                      amount: getTotalPrice(),
                      textStyle:
                          AppTextStyle.s14_w600(color: context.colors.primary),
                      currencyStyle:
                          AppTextStyle.s14_w600(color: context.colors.primary),
                    ),
                    const Spacer(),
                    Text("${tr("quantity")} : ${cartItem.quantity}",
                        style: AppTextStyle.s14_w400(color: context.colors.black)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  String getTotalPrice(){
    var total = double.parse(cartItem.price.cleanNumber) * cartItem.quantity;
    return total.toStringAsFixed(2);
  }

  String getPrice(){
    var price = double.parse(cartItem.price.cleanNumber);
    return price.toStringAsFixed(2);
  }


}
