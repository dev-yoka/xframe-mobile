import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Light theme.
final CupertinoThemeData xfLightTheme = CupertinoThemeData(
  brightness: Brightness.light,
  primaryColor: XfTokens.brandPrimary,
  scaffoldBackgroundColor: CupertinoColors.systemBackground,
  // Let Cupertino apply its own translucency.
  barBackgroundColor: null,
  textTheme: CupertinoTextThemeData(
    primaryColor: CupertinoColors.label,
    textStyle: XfTokens.body.copyWith(color: CupertinoColors.label),
    actionTextStyle: XfTokens.headline.copyWith(color: XfTokens.brandPrimary),
    tabLabelTextStyle: XfTokens.caption1.copyWith(
      color: CupertinoColors.secondaryLabel,
    ),
    navTitleTextStyle: XfTokens.headline.copyWith(color: CupertinoColors.label),
    navLargeTitleTextStyle:
        XfTokens.largeTitle.copyWith(color: CupertinoColors.label),
    navActionTextStyle:
        XfTokens.headline.copyWith(color: XfTokens.brandPrimary),
    pickerTextStyle: XfTokens.body.copyWith(color: CupertinoColors.label),
    dateTimePickerTextStyle:
        XfTokens.body.copyWith(color: CupertinoColors.label),
  ),
);

/// Dark theme.
final CupertinoThemeData xfDarkTheme = CupertinoThemeData(
  brightness: Brightness.dark,
  primaryColor: XfTokens.brandPrimary,
  scaffoldBackgroundColor: CupertinoColors.systemBackground,
  barBackgroundColor: null,
  textTheme: CupertinoTextThemeData(
    primaryColor: CupertinoColors.label,
    textStyle: XfTokens.body.copyWith(color: CupertinoColors.label),
    actionTextStyle: XfTokens.headline.copyWith(color: XfTokens.brandPrimary),
    tabLabelTextStyle: XfTokens.caption1.copyWith(
      color: CupertinoColors.secondaryLabel,
    ),
    navTitleTextStyle: XfTokens.headline.copyWith(color: CupertinoColors.label),
    navLargeTitleTextStyle:
        XfTokens.largeTitle.copyWith(color: CupertinoColors.label),
    navActionTextStyle:
        XfTokens.headline.copyWith(color: XfTokens.brandPrimary),
    pickerTextStyle: XfTokens.body.copyWith(color: CupertinoColors.label),
    dateTimePickerTextStyle:
        XfTokens.body.copyWith(color: CupertinoColors.label),
  ),
);
