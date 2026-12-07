import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/constants/app_constants.dart';
import 'package:flutter_tdd/core/helpers/currency_helper.dart';
import 'package:flutter_tdd/core/extensions/string_helper_extension.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';

import '../constants/gaps.dart';
import '../theme/colors/app_colors.dart';

/// A widget that displays the UAE Dirham currency symbol (د.إ)
/// using the dirhamicon font family.
///
/// Based on the dirhamicon.com font which provides Unicode characters:
/// - u+e001: Standard Dirham symbol
/// - u+e002: Alternative Dirham symbol
class DirhamCurrencySymbol extends StatelessWidget {
  final bool useAlternativeSymbol;

  final TextStyle? textStyle;
  final double? currencyOffset;
  const DirhamCurrencySymbol({
    Key? key,
    this.useAlternativeSymbol = false,
    this.textStyle,
    this.currencyOffset,
  }) : super(key: key);

  /// Create a small currency symbol
  DirhamCurrencySymbol.small({
    Key? key,
    Color? color,
    FontWeight? fontWeight,
    bool useAlternativeSymbol = false,
    TextStyle? textStyle,
  }) : this(
          key: key,
          useAlternativeSymbol: useAlternativeSymbol,
          textStyle: AppTextStyle.s12_w400(
              color: color ?? AppColors.noContextInstance.primary),
        );

  /// Create a medium currency symbol
  DirhamCurrencySymbol.medium({
    Key? key,
    Color? color,
    FontWeight? fontWeight,
    bool useAlternativeSymbol = false,
    TextStyle? textStyle,
  }) : this(
          key: key,
          useAlternativeSymbol: useAlternativeSymbol,
          textStyle: AppTextStyle.s15_w400(
              color: color ?? AppColors.noContextInstance.primary),
        );

  /// Create a large currency symbol
  DirhamCurrencySymbol.large({
    Key? key,
    Color? color,
    FontWeight? fontWeight,
    bool useAlternativeSymbol = false,
    TextStyle? textStyle,
    double? size,
  }) : this(
          key: key,
          useAlternativeSymbol: useAlternativeSymbol,
          textStyle: AppTextStyle.s24_w400(
              color: color ?? AppColors.noContextInstance.primary),
        );

  @override
  Widget build(BuildContext context) {
    /// outside UAE -> dashboard currency symbol kept in GlobalState
    if (!AppConstants.isUAE) {
      final apiSymbol = CurrencyHelper.symbol;
      if (apiSymbol.isNotEmpty) {
        return Text(
          apiSymbol,
          style:
              textStyle ?? AppTextStyle.s16_w400(color: context.colors.primary),
        );
      }
    }

    /// inside UAE -> legacy dirham glyph
    return Transform.translate(
      offset: Offset(0, currencyOffset ?? 1),
      child: Text(
        useAlternativeSymbol ? AppTheme.dirhamIcon2 : AppTheme.dirhamIcon,
        style: (textStyle?.copyWith(
                fontFamily: AppTheme.dirhamFontFamily, height: 0)) ??
            AppTextStyle.s16_w400(color: context.colors.primary).copyWith(
              fontFamily: AppTheme.dirhamFontFamily,
              height: 1,
            ),
      ),
    );
  }
}

/// A widget that displays a price with the Dirham currency symbol

/// Extension to easily add Dirham currency symbol to Text widgets
extension DirhamTextExtension on Text {
  /// Add Dirham currency symbol to the text
  Widget withDirhamSymbol({
    bool useAlternativeSymbol = false,
    double? symbolSize,
    Color? symbolColor,
    FontWeight? symbolWeight,
    TextStyle? symbolStyle,
    double? currencyOffset,
  }) {
    final Widget symbolWidget = DirhamCurrencySymbol(
      useAlternativeSymbol: useAlternativeSymbol,
      textStyle: symbolStyle ?? style,
      currencyOffset: currencyOffset,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,

      /// UAE -> symbol then amount. outside UAE -> amount then symbol
      children: AppConstants.isUAE
          ? [symbolWidget, Gaps.hGap2, this]
          : [this, Gaps.hGap2, symbolWidget],
    );
  }
}
