part of 'widgets_imports.dart';

class CountryCodeItemWidget extends StatelessWidget {
  final CountryCode country;
  final String name;
  final VoidCallback onTap;

  const CountryCodeItemWidget({
    super.key,
    required this.country,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: Dimens.paddingH20V15,
        child: Row(
          children: [
            country.flagImage(width: Dimens.dp30),
            Gaps.hGap15,
            Expanded(
              child: Text(
                name,
                style: AppTextStyle.s14_w500(color: context.colors.black),
              ),
            ),
            Gaps.hGap10,
            Text(
              country.dialCode,
              style: AppTextStyle.s14_w400(color: context.colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
