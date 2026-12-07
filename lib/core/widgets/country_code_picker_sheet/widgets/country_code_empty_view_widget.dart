part of 'widgets_imports.dart';

class CountryCodeEmptyViewWidget extends StatelessWidget {
  const CountryCodeEmptyViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.search_off_rounded,
          size: Dimens.dp60,
          color: context.colors.gray8,
        ),
        Gaps.vGap10,
        Text(
          tr("noResults"),
          style: AppTextStyle.s16_w600(color: context.colors.black),
        ),
      ],
    );
  }
}
