part of 'country_code_picker_sheet_imports.dart';

class CountryCodePickerSheet extends StatefulWidget {
  const CountryCodePickerSheet({super.key});

  @override
  State<CountryCodePickerSheet> createState() => _CountryCodePickerSheetState();
}

class _CountryCodePickerSheetState extends State<CountryCodePickerSheet> {
  final CountryCodePickerSheetController controller =
      CountryCodePickerSheetController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.75,
      margin: const EdgeInsets.only(top: kToolbarHeight),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: Dimens.sheetBorderRadius
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          children: [
            Gaps.vGap16,
            Text(
              tr("chooseRegion"),
              style: AppTextStyle.s16_w700(color: context.colors.black),
            ),
            Gaps.vGap16,
            Padding(
              padding: Dimens.paddingHorizontal15PX,
              child: CustomSearchFiledWidget(
                txtController: controller.searchController,
                hint: tr("searchCountryNameCode"),
                height: Dimens.dp40,
                onPressSearch: () =>
                    controller.onSearch(controller.searchController.text),
                onChange: controller.onSearch,
                onPressClear: () => controller.onSearch(""),
              ),
            ),
            Gaps.vGap10,
            Expanded(
              child: BlocBuilder<GenericBloc<List<CountryCode>>,
                  GenericState<List<CountryCode>>>(
                bloc: controller.countriesCubit,
                builder: (context, state) {
                  final countries = state.data;
                  if (countries.isEmpty) {
                    return const CountryCodeEmptyViewWidget();
                  }
                  return ListView.builder(
                    itemCount: countries.length,
                    itemBuilder: (context, index) {
                      final country = countries[index];
                      return CountryCodeItemWidget(
                        country: country,
                        name: controller.displayName(context, country),
                        onTap: () => Navigator.pop(context, country),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
