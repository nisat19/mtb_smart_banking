import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';

@immutable
class CustomThemes extends ThemeExtension<CustomThemes> {
  const CustomThemes({
    required this.appLogo,
    required this.themeMode,
    required this.themeData,
    required this.neoBasePrimary,
    required this.neoBaseSecondary,
    required this.primary,
    required this.secondary,
    required this.headerPrimary,
    required this.headerSecondary,
    required this.cardBoxPrimary,
    required this.cardBoxBorder,
    required this.listCardPrimary,
    required this.listCardSecondary,
    required this.listCardBorder,
    required this.listCardTertiary,
    required this.listCardTextPrimary,
    required this.dashboardCardSubTitle,
    required this.textPrimary,
    required this.textSecondary,
    required this.textAccent,
    required this.backgroundColor,
    required this.topNavigationBarActive,
    required this.topNavigationBarInactive,
    required this.topNavigationTextActive,
    required this.topNavigationTextInactive,
    required this.bottomNavigationBarColor,
    required this.bottomNavigationTextActive,
    required this.bottomNavigationTextInactive,
    required this.buttonPrimary,
    required this.buttonSecondary,
    required this.buttonDisable,
    required this.success,
    required this.failed,
    required this.bottomTabPrimary,
    required this.bottomTabSecondary,
    required this.fabPrimary,
    required this.fabSecondary,
    required this.headerBgAsset,
    required this.headerBgSecondaryAsset,
    required this.dashboardCardTitle,
    required this.dashboardCardBgSecondary,
    required this.dashboardTitle,
    required this.dashboardText,
    required this.dashboardIcon,
    required this.dashboardIconBackgroundPrimary,
    required this.dashboardIconBackgroundSecondary,
    required this.headerIcon,
    required this.headerIconBackground,
    required this.headerText,
    required this.headerSubText,
    required this.cardBgAsset,
    required this.cardBgAnim,
    required this.textColorCharcoalGray,
    required this.chartBlue,
    required this.chartGreen,
    required this.chartTeal,
    required this.chartViolet,
    required this.chartYellow,
    required this.chartOrange,
    required this.chartPink,
    required this.backgroundSecondaryColor,
    required this.viewForBalanceColor,
    required this.demoTestTwo,
    required this.amountTextColor,
    required this.graphIconColor,
    required this.demoTestOne,
    required this.primaryAltarColor,
    required this.demoTestThree,
  });

  final String? appLogo;
  final Brightness? themeMode;
  final ThemeData? themeData;
  final Color? neoBasePrimary;
  final Color? neoBaseSecondary;
  final Color? primary;
  final Color? secondary;
  final Color? headerPrimary;
  final Color? headerSecondary;
  final Color? cardBoxPrimary;
  final Color? cardBoxBorder;
  final Color? listCardPrimary;
  final Color? listCardSecondary;
  final Color? listCardBorder;
  final Color? listCardTertiary;
  final Color? listCardTextPrimary;
  final Color? dashboardCardSubTitle;
  final Color? textPrimary;
  final Color? textSecondary;
  final Color? textAccent;
  final Color? backgroundColor;
  final Color? topNavigationBarActive;
  final Color? topNavigationBarInactive;
  final Color? topNavigationTextActive;
  final Color? topNavigationTextInactive;
  final Color? bottomNavigationBarColor;
  final Color? bottomNavigationTextActive;
  final Color? bottomNavigationTextInactive;
  final Color? buttonPrimary;
  final Color? buttonSecondary;
  final Color? buttonDisable;
  final Color? success;
  final Color? failed;
  final Color? bottomTabPrimary;
  final Color? bottomTabSecondary;
  final Color? fabPrimary;
  final Color? fabSecondary;
  final String? headerBgAsset;
  final String? headerBgSecondaryAsset;
  final Color? dashboardCardTitle;
  final Color? dashboardCardBgSecondary;
  final Color? dashboardTitle;
  final Color? dashboardText;
  final Color? dashboardIcon;
  final Color? dashboardIconBackgroundPrimary;
  final Color? dashboardIconBackgroundSecondary;
  final Color? headerIcon;
  final Color? headerIconBackground;
  final Color? headerText;
  final Color? headerSubText;
  final String? cardBgAsset;
  final String? cardBgAnim;
  final Color? textColorCharcoalGray;
  final Color? chartBlue;
  final Color? chartGreen;
  final Color? chartTeal;
  final Color? chartViolet;
  final Color? chartYellow;
  final Color? chartOrange;
  final Color? chartPink;
  final Color? backgroundSecondaryColor;
  final Color? viewForBalanceColor;
  final Color? demoTestTwo;
  final Color? amountTextColor;
  final Color? graphIconColor;
  final Color? demoTestOne;
  final Color? primaryAltarColor;
  final Color? demoTestThree;

  @override
  CustomThemes copyWith({
    String? appLogo,
    Brightness? themeMode,
    ThemeData? themeData,
    Color? neoBasePrimary,
    Color? neoBaseSecondary,
    Color? primary,
    Color? secondary,
    Color? textAccent,
    Color? headerPrimary,
    Color? headerSecondary,
    Color? listCardPrimary,
    Color? listCardSecondary,
    Color? listCardBorder,
    Color? listCardTertiary,
    Color? listCardTextPrimary,
    Color? cardBoxPrimary,
    Color? cardBoxBorder,
    Color? textPrimary,
    Color? textSecondary,
    Color? backgroundColor,
    Color? topNavigationBarActive,
    Color? topNavigationBarInactive,
    Color? topNavigationTextActive,
    Color? topNavigationTextInactive,
    Color? bottomNavigationBarColor,
    Color? bottomNavigationTextActive,
    Color? bottomNavigationTextInactive,
    Color? buttonPrimary,
    Color? buttonDisable,
    Color? success,
    Color? failed,
    Color? bottomTabPrimary,
    Color? bottomTabSecondary,
    Color? fabPrimary,
    Color? fabSecondary,
    String? headerBgAsset,
    String? headerBgSecondaryAsset,
    Color? dashboardCardTitle,
    Color? dashboardCardBgSecondary,
    Color? dashboardText,
    Color? dashboardIcon,
    Color? dashboardIconBackgroundPrimary,
    Color? dashboardIconBackgroundSecondary,
    Color? headerIcon,
    Color? headerIconBackground,
    Color? headerText,
    Color? headerSubText,
    String? cardBgAsset,
    String? cardBgAnim,
    Color? textColorCharcoalGray,
    Color? chartBlue,
    Color? chartGreen,
    Color? chartTeal,
    Color? chartViolet,
    Color? chartYellow,
    Color? chartOrange,
    Color? chartPink,
    Color? backgroundSecondaryColor,
    Color? viewForBalanceColor,
    Color? demoTestTwo,
    Color? amountTextColor,
    Color? graphIconColor,
    Color? demoTestOne,
    Color? primaryAltarColor,
    Color? demoTestThree,
  }) {
    return CustomThemes(
      appLogo: appLogo ?? appLogo,
      themeMode: themeMode ?? themeMode,
      themeData: themeData ?? themeData,
      neoBasePrimary: neoBasePrimary ?? this.neoBasePrimary,
      neoBaseSecondary: neoBaseSecondary ?? this.neoBaseSecondary,
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      headerPrimary: headerPrimary ?? this.headerPrimary,
      headerSecondary: headerSecondary ?? this.headerSecondary,
      cardBoxPrimary: cardBoxPrimary ?? cardBoxPrimary,
      cardBoxBorder: cardBoxBorder ?? this.cardBoxBorder,
      listCardPrimary: listCardPrimary ?? listCardPrimary,
      listCardSecondary: listCardSecondary ?? listCardSecondary,
      listCardBorder: listCardBorder ?? listCardBorder,
      listCardTertiary: listCardTertiary ?? listCardTertiary,
      listCardTextPrimary: listCardTextPrimary ?? listCardTextPrimary,
      dashboardCardSubTitle: dashboardCardSubTitle ?? dashboardCardSubTitle,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textAccent: textAccent ?? this.textAccent,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      topNavigationBarActive:
          topNavigationBarActive ?? this.topNavigationBarActive,
      topNavigationBarInactive:
          topNavigationBarInactive ?? this.topNavigationBarInactive,
      topNavigationTextActive:
          topNavigationTextActive ?? this.topNavigationTextActive,
      topNavigationTextInactive:
          topNavigationTextInactive ?? this.topNavigationTextInactive,
      bottomNavigationBarColor:
          bottomNavigationBarColor ?? this.bottomNavigationBarColor,
      bottomNavigationTextActive:
          bottomNavigationTextActive ?? this.bottomNavigationTextActive,
      bottomNavigationTextInactive:
          bottomNavigationTextInactive ?? this.bottomNavigationTextInactive,
      buttonPrimary: buttonPrimary ?? this.buttonPrimary,
      buttonSecondary: buttonSecondary ?? buttonSecondary,
      buttonDisable: buttonDisable ?? this.buttonDisable,
      success: success ?? this.success,
      failed: failed ?? this.failed,
      bottomTabPrimary: bottomTabPrimary ?? this.bottomTabPrimary,
      bottomTabSecondary: bottomTabSecondary ?? this.bottomTabSecondary,
      fabPrimary: fabPrimary ?? this.fabPrimary,
      fabSecondary: fabSecondary ?? this.fabSecondary,
      headerBgAsset: headerBgAsset ?? this.headerBgAsset,
      headerBgSecondaryAsset:
          headerBgSecondaryAsset ?? this.headerBgSecondaryAsset,
      dashboardCardTitle: dashboardCardTitle ?? this.dashboardCardTitle,
      dashboardCardBgSecondary:
          dashboardCardBgSecondary ?? this.dashboardCardBgSecondary,
      dashboardTitle: dashboardTitle ?? dashboardTitle,
      dashboardText: dashboardText ?? this.dashboardText,
      dashboardIcon: dashboardIcon ?? this.dashboardIcon,
      dashboardIconBackgroundPrimary:
          dashboardIconBackgroundPrimary ?? this.dashboardIconBackgroundPrimary,
      dashboardIconBackgroundSecondary: dashboardIconBackgroundSecondary ??
          this.dashboardIconBackgroundSecondary,
      headerIcon: headerIcon ?? this.headerIcon,
      headerIconBackground: headerIconBackground ?? this.headerIconBackground,
      headerText: headerText ?? this.headerText,
      headerSubText: headerSubText ?? this.headerSubText,
      cardBgAsset: cardBgAsset ?? this.cardBgAsset,
      cardBgAnim: cardBgAnim ?? this.cardBgAnim,
      textColorCharcoalGray:
          textColorCharcoalGray ?? this.textColorCharcoalGray,
      chartGreen: chartGreen ?? this.chartGreen,
      chartTeal: chartTeal ?? this.chartTeal,
      chartViolet: chartViolet ?? this.chartViolet,
      chartYellow: chartYellow ?? this.chartYellow,
      chartOrange: chartOrange ?? this.chartOrange,
      chartPink: chartPink ?? this.chartPink,
      chartBlue: chartBlue ?? this.chartBlue,
      backgroundSecondaryColor:
          backgroundSecondaryColor ?? this.backgroundSecondaryColor,
      viewForBalanceColor: viewForBalanceColor ?? this.viewForBalanceColor,
      demoTestTwo: demoTestTwo ?? this.demoTestTwo,
      amountTextColor: amountTextColor ?? this.amountTextColor,
      graphIconColor: graphIconColor ?? this.graphIconColor,
      demoTestOne: demoTestOne ?? this.demoTestOne,
      primaryAltarColor: primaryAltarColor ?? this.primaryAltarColor,
      demoTestThree: demoTestThree ?? this.demoTestThree,
    );
  }

  // Controls how the properties change on theme changes
  @override
  CustomThemes lerp(ThemeExtension<CustomThemes>? other, double t) {
    if (other is! CustomThemes) {
      return this;
    }

    if (other is! Color) {
      return this;
    }

    return CustomThemes(
      appLogo: null,
      themeMode: null,
      themeData: null,
      neoBasePrimary: Color.lerp(neoBasePrimary, other.neoBasePrimary, t),
      neoBaseSecondary: Color.lerp(neoBaseSecondary, other.neoBaseSecondary, t),
      primary: Color.lerp(primary, other.primary, t),
      secondary: Color.lerp(secondary, other.secondary, t),
      headerPrimary: Color.lerp(headerPrimary, other.headerPrimary, t),
      headerSecondary: Color.lerp(headerSecondary, other.headerSecondary, t),
      cardBoxPrimary: Color.lerp(cardBoxPrimary, other.cardBoxPrimary, t),
      cardBoxBorder: Color.lerp(cardBoxBorder, other.cardBoxBorder, t),
      listCardPrimary: Color.lerp(listCardPrimary, other.listCardPrimary, t),
      listCardSecondary:
          Color.lerp(listCardSecondary, other.listCardSecondary, t),
      listCardBorder: Color.lerp(listCardBorder, other.listCardBorder, t),
      listCardTertiary: Color.lerp(listCardTertiary, other.listCardTertiary, t),
      listCardTextPrimary:
          Color.lerp(listCardTextPrimary, other.listCardTextPrimary, t),
      dashboardCardSubTitle:
          Color.lerp(dashboardCardSubTitle, other.dashboardCardSubTitle, t),
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t),
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t),
      textAccent: Color.lerp(textAccent, other.textAccent, t),
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t),
      topNavigationBarActive:
          Color.lerp(topNavigationBarActive, other.topNavigationBarActive, t),
      topNavigationBarInactive: Color.lerp(
          topNavigationBarInactive, other.topNavigationBarInactive, t),
      topNavigationTextActive:
          Color.lerp(topNavigationTextActive, other.topNavigationTextActive, t),
      topNavigationTextInactive: Color.lerp(
          topNavigationTextInactive, other.topNavigationTextInactive, t),
      bottomNavigationBarColor: Color.lerp(
          bottomNavigationBarColor, other.bottomNavigationBarColor, t),
      bottomNavigationTextActive: Color.lerp(
          bottomNavigationTextActive, other.bottomNavigationTextActive, t),
      bottomNavigationTextInactive: Color.lerp(
          bottomNavigationTextInactive, other.bottomNavigationTextInactive, t),
      buttonPrimary: Color.lerp(buttonPrimary, other.buttonPrimary, t),
      buttonSecondary: Color.lerp(buttonSecondary, other.buttonSecondary, t),
      buttonDisable: Color.lerp(buttonDisable, other.buttonDisable, t),
      success: Color.lerp(success, other.success, t),
      failed: Color.lerp(failed, other.failed, t),
      bottomTabPrimary: Color.lerp(bottomTabPrimary, other.bottomTabPrimary, t),
      bottomTabSecondary:
          Color.lerp(bottomTabSecondary, other.bottomTabSecondary, t),
      fabPrimary: Color.lerp(fabPrimary, other.fabPrimary, t),
      fabSecondary: Color.lerp(fabSecondary, other.fabSecondary, t),
      headerBgAsset: null,
      headerBgSecondaryAsset: null,
      dashboardCardTitle:
          Color.lerp(dashboardCardTitle, other.dashboardCardTitle, t),
      dashboardCardBgSecondary: Color.lerp(
          dashboardCardBgSecondary, other.dashboardCardBgSecondary, t),
      dashboardTitle: Color.lerp(dashboardTitle, other.dashboardTitle, t),
      dashboardText: Color.lerp(dashboardText, other.dashboardText, t),
      dashboardIcon: Color.lerp(dashboardIcon, other.dashboardIcon, t),
      dashboardIconBackgroundPrimary: Color.lerp(dashboardIconBackgroundPrimary,
          other.dashboardIconBackgroundPrimary, t),
      dashboardIconBackgroundSecondary: Color.lerp(
          dashboardIconBackgroundSecondary,
          other.dashboardIconBackgroundSecondary,
          t),
      headerIcon: Color.lerp(headerIcon, other.headerIcon, t),
      headerIconBackground:
          Color.lerp(headerIconBackground, other.headerIconBackground, t),
      headerText: Color.lerp(headerText, other.headerText, t),
      headerSubText: Color.lerp(headerSubText, other.headerSubText, t),
      cardBgAsset: null,
      cardBgAnim: 'assets/json/acc_bg_anim_green.json',
      textColorCharcoalGray:
          Color.lerp(textColorCharcoalGray, other.textColorCharcoalGray, t)!,
      chartBlue: Color.lerp(chartBlue, other.chartBlue, t),
      chartGreen: Color.lerp(chartGreen, other.chartGreen, t),
      chartTeal: Color.lerp(chartTeal, other.chartTeal, t),
      chartViolet: Color.lerp(chartViolet, other.chartViolet, t),
      chartYellow: Color.lerp(chartYellow, other.chartYellow, t),
      chartOrange: Color.lerp(chartOrange, other.chartOrange, t),
      chartPink: Color.lerp(chartPink, other.chartPink, t),
      backgroundSecondaryColor: Color.lerp(
          backgroundSecondaryColor, other.backgroundSecondaryColor, t),
      viewForBalanceColor:
          Color.lerp(viewForBalanceColor, other.viewForBalanceColor, t),
      demoTestTwo: Color.lerp(demoTestTwo, other.demoTestTwo, t),
      amountTextColor: Color.lerp(amountTextColor, other.amountTextColor, t),
      graphIconColor: Color.lerp(graphIconColor, other.graphIconColor, t),
      demoTestOne: Color.lerp(demoTestOne, other.demoTestOne, t),
      primaryAltarColor:
          Color.lerp(primaryAltarColor, other.primaryAltarColor, t),
      demoTestThree:
          Color.lerp(demoTestThree, other.demoTestThree, t),
    );
  }

  static final neo = CustomThemes(
    appLogo: 'assets/svg/mtb_logo.svg',
    themeMode: Brightness.light,
    themeData: ThemeData.light(),
    neoBasePrimary: HexColor.fromHex('#862C8A'),
    neoBaseSecondary: HexColor.fromHex('#009C91'),
    primary: HexColor.fromHex('#1A515F'),
    secondary: HexColor.fromHex('#0A8E78'),
    headerPrimary: HexColor.fromHex('#19525E'),
    headerSecondary: HexColor.fromHex('#0A8E78'),
    cardBoxPrimary: HexColor.fromHex('#F8F8F8'),
    cardBoxBorder: HexColor.fromHex('#D3C1D3'),
    listCardPrimary: HexColor.fromHex('#EEEAF4'),
    listCardSecondary: HexColor.fromHex('#FEFFFF'),
    listCardBorder: HexColor.fromHex('#D6CACD'),
    listCardTertiary: HexColor.fromHex('#D8E4E6'),
    listCardTextPrimary: HexColor.fromHex('#47485B'),
    textPrimary: HexColor.fromHex('#313131'),
    textSecondary: HexColor.fromHex('#868686'),
    textAccent: HexColor.fromHex('#5B5B5B'),
    backgroundColor: Colors.white,
    topNavigationBarActive: HexColor.fromHex('#F6F6F6'),
    topNavigationBarInactive: HexColor.fromHex('#DCDCDC'),
    topNavigationTextActive: HexColor.fromHex('#5B5B5B'),
    topNavigationTextInactive: HexColor.fromHex('#313131'),
    bottomNavigationBarColor: HexColor.fromHex('#E9F1F2'),
    bottomNavigationTextActive: HexColor.fromHex('#149684'),
    bottomNavigationTextInactive: HexColor.fromHex('#31375E'),
    buttonPrimary: HexColor.fromHex('#148F96'),
    buttonSecondary: HexColor.fromHex('#5C9353'),
    buttonDisable: HexColor.fromHex('#E8E8E8'),
    success: HexColor.fromHex('#19535F'),
    failed: HexColor.fromHex('#757575'),
    bottomTabPrimary: HexColor.fromHex('#E9F1F2'),
    bottomTabSecondary: HexColor.fromHex('#1A5663'),
    fabPrimary: HexColor.fromHex('#00949C'),
    fabSecondary: HexColor.fromHex('#4FBA56'),
    headerBgAsset: 'assets/png/mtb_theme_logo_primary.png',
    headerBgSecondaryAsset: 'assets/png/header_m_line.png',
    dashboardCardTitle: HexColor.fromHex('#1A515F'),
    dashboardCardBgSecondary: HexColor.fromHex('#FFFFFF').withOpacity(0.3),
    dashboardTitle: HexColor.fromHex('#276345'),
    dashboardText: HexColor.fromHex('#313131'),
    dashboardIcon: HexColor.fromHex('#1A515F'),
    dashboardIconBackgroundPrimary: HexColor.fromHex('#F3F1F7'),
    dashboardIconBackgroundSecondary: HexColor.fromHex('#FCF7FA'),
    headerIcon: HexColor.fromHex('#FFFFFF'),
    dashboardCardSubTitle: Colors.white,
    headerIconBackground: HexColor.fromHex('#000000').withOpacity(0.2),
    headerText: HexColor.fromHex('#FFFFFF'),
    headerSubText: HexColor.fromHex('#FFFFFF').withOpacity(0.6),
    cardBgAsset: 'assets/png/acc_cotainer_neo.png',
    cardBgAnim: 'assets/json/acc_bg_anim.json',
    textColorCharcoalGray: HexColor.fromHex('#373737'),
    chartBlue: HexColor.fromHex('#0066CC'),
    chartGreen: HexColor.fromHex('#4CB140'),
    chartTeal: HexColor.fromHex('#009596'),
    chartViolet: HexColor.fromHex('#5752D1'),
    chartYellow: HexColor.fromHex('#F4C146'),
    chartOrange: HexColor.fromHex('#EC7A08'),
    chartPink: HexColor.fromHex('#FF73B4'),
    backgroundSecondaryColor: HexColor.fromHex('#FFFFFF'),
    viewForBalanceColor: HexColor.fromHex('#053342'),
    demoTestTwo: HexColor.fromHex('#1A515F'),
    amountTextColor: HexColor.fromHex('#313131'),
    graphIconColor: HexColor.fromHex('#FFFFFF'),
    demoTestOne: HexColor.fromHex('#2D1A23'),
    primaryAltarColor: HexColor.fromHex('#1A515F'),
    demoTestThree: HexColor.fromHex('#000000'),
  );

  static final bloom = CustomThemes(
    appLogo: 'assets/svg/mtb_logo.svg',
    themeMode: Brightness.dark,
    themeData: ThemeData.light(),
    neoBasePrimary: HexColor.fromHex('#862C8A'),
    neoBaseSecondary: HexColor.fromHex('#009C91'),
    primary: HexColor.fromHex('#31375E'),
    secondary: HexColor.fromHex('#31375E'),
    headerPrimary: HexColor.fromHex('#EAEAEA'),
    headerSecondary: HexColor.fromHex('#EAEAEA'),
    cardBoxPrimary: HexColor.fromHex('#F8F8F8'),
    cardBoxBorder: HexColor.fromHex('#D3C1D3'),
    listCardPrimary: HexColor.fromHex('#EEEAF4'),
    listCardSecondary: HexColor.fromHex('#FEFFFF'),
    listCardBorder: HexColor.fromHex('#D6CACD'),
    listCardTertiary: HexColor.fromHex('#D8E4E6'),
    listCardTextPrimary: HexColor.fromHex('#47485B'),
    textPrimary: HexColor.fromHex('#313131'),
    textSecondary: HexColor.fromHex('#868686'),
    textAccent: HexColor.fromHex('#5B5B5B'),
    backgroundColor: Colors.white,
    topNavigationBarActive: HexColor.fromHex('#F6F6F6'),
    topNavigationBarInactive: HexColor.fromHex('#DCDCDC'),
    topNavigationTextActive: HexColor.fromHex('#5B5B5B'),
    topNavigationTextInactive: HexColor.fromHex('#313131'),
    bottomNavigationBarColor: HexColor.fromHex('#E9F1F2'),
    bottomNavigationTextActive: HexColor.fromHex('#149684'),
    bottomNavigationTextInactive: HexColor.fromHex('#31375E'),
    buttonPrimary: HexColor.fromHex('#148F96'),
    buttonSecondary: HexColor.fromHex('#5C9353'),
    buttonDisable: HexColor.fromHex('#E8E8E8'),
    success: HexColor.fromHex('#19535F'),
    failed: HexColor.fromHex('#757575'),
    bottomTabPrimary: HexColor.fromHex('#E9F1F2'),
    bottomTabSecondary: HexColor.fromHex('#1A5663'),
    fabPrimary: HexColor.fromHex('#00949C'),
    fabSecondary: HexColor.fromHex('#4FBA56'),
    headerBgAsset: 'assets/png/mtb_theme_logo_primary.png',
    headerBgSecondaryAsset: 'assets/png/header_m_line.png',
    dashboardCardTitle: HexColor.fromHex('#053342'),
    dashboardCardBgSecondary: HexColor.fromHex('#B8C7CE').withOpacity(0.3),
    dashboardTitle: HexColor.fromHex('#276345'),
    dashboardText: HexColor.fromHex('#313131'),
    dashboardIcon: HexColor.fromHex('#31375E'),
    dashboardIconBackgroundPrimary: HexColor.fromHex('#F3F1F7'),
    dashboardIconBackgroundSecondary: HexColor.fromHex('#FCF7FA'),
    headerIcon: HexColor.fromHex('#FFFFFF'),
    dashboardCardSubTitle: HexColor.fromHex('#31375E'),
    headerIconBackground: HexColor.fromHex('#000000').withOpacity(0.2),
    headerText: HexColor.fromHex('#31375E'),
    headerSubText: HexColor.fromHex('#31375E'),
    cardBgAsset: 'assets/png/acc_cotainer_bloom.png',
    cardBgAnim: 'assets/json/acc_bg_anim_green.json',
    textColorCharcoalGray: HexColor.fromHex('#373737'),
    chartBlue: HexColor.fromHex('#0066CC'),
    chartGreen: HexColor.fromHex('#4CB140'),
    chartTeal: HexColor.fromHex('#009596'),
    chartViolet: HexColor.fromHex('#5752D1'),
    chartYellow: HexColor.fromHex('#F4C146'),
    chartOrange: HexColor.fromHex('#EC7A08'),
    chartPink: HexColor.fromHex('#FF73B4'),
    backgroundSecondaryColor: HexColor.fromHex('#FFFFFF'),
    viewForBalanceColor: HexColor.fromHex('#053342'),
    demoTestTwo: HexColor.fromHex('#1A515F'),
    amountTextColor: HexColor.fromHex('#313131'),
    graphIconColor: HexColor.fromHex('#FFFFFF'),
    demoTestOne: HexColor.fromHex('#E8E8E8'),
    primaryAltarColor: HexColor.fromHex('#31375E'),
    demoTestThree: HexColor.fromHex('#000000'),
  );

  // the Dark theme
  static final dark = CustomThemes(
    appLogo: 'assets/svg/mtb_logo_white.svg',
    themeMode: Brightness.light,
    themeData: ThemeData.dark(),
    neoBasePrimary: HexColor.fromHex('#D3C1D3'),
    neoBaseSecondary: HexColor.fromHex('#D3C1D3'),
    primary: HexColor.fromHex('#1F0E22'),
    secondary: HexColor.fromHex('#494949'),
    headerPrimary: HexColor.fromHex('#200E22'),
    headerSecondary: HexColor.fromHex('#200E22'),
    cardBoxPrimary: HexColor.fromHex('#373737'),
    cardBoxBorder: HexColor.fromHex('#000000').withOpacity(0.1),
    listCardPrimary:
        HexColor.fromHex('#373737'), // HexColor.fromHex('#494949'),
    listCardSecondary:
        HexColor.fromHex('#373737'), //HexColor.fromHex('#FEFFFF'),
    listCardBorder: HexColor.fromHex('#D6CACD'),
    listCardTertiary: HexColor.fromHex('#4F4F4F'),
    listCardTextPrimary: HexColor.fromHex('#FFFFFF')
        .withOpacity(0.6), //HexColor.fromHex('#47485B'),
    textPrimary: HexColor.fromHex('#FFFFFF'),
    textSecondary: HexColor.fromHex('#FFFFFF').withOpacity(0.6),
    textAccent: const Color.fromRGBO(187, 138, 82, 1),
    backgroundColor: HexColor.fromHex('#181818'),
    topNavigationBarActive: HexColor.fromHex('#191919'),
    topNavigationBarInactive: HexColor.fromHex('#373737'),
    topNavigationTextActive: HexColor.fromHex('#FFFFFF'),
    topNavigationTextInactive: HexColor.fromHex('#FFFFFF'),
    bottomNavigationBarColor: HexColor.fromHex('#494949'),
    bottomNavigationTextActive: HexColor.fromHex('#BAFFAB'),
    bottomNavigationTextInactive: HexColor.fromHex('#FFFFFF').withOpacity(0.6),
    buttonPrimary: HexColor.fromHex('#148F96'),
    buttonSecondary: HexColor.fromHex('#5C9353'),
    buttonDisable: HexColor.fromHex('#494949'),
    success: HexColor.fromHex('#19535F'),
    failed: HexColor.fromHex('#757575'),
    bottomTabPrimary: HexColor.fromHex('#494949'),
    bottomTabSecondary: HexColor.fromHex('#1A5663'),
    fabPrimary: HexColor.fromHex('#00949C'),
    fabSecondary: HexColor.fromHex('#5EBA4F'),
    headerBgAsset: 'assets/png/mtb_theme_logo_primary.png',
    headerBgSecondaryAsset: 'assets/png/header_m_line.png',
    dashboardCardTitle: HexColor.fromHex('#FFFFFF'),
    dashboardCardBgSecondary: HexColor.fromHex('#737373'),
    dashboardTitle: HexColor.fromHex('#EBEBEB'),
    dashboardText: HexColor.fromHex('#F1F1F1'),
    dashboardIcon: HexColor.fromHex('#CFFFEE'),
    dashboardIconBackgroundPrimary: HexColor.fromHex('#2B2528'),
    dashboardIconBackgroundSecondary: HexColor.fromHex('#2B2528'),
    headerIcon: HexColor.fromHex('#FFFFFF'),
    dashboardCardSubTitle: Colors.white,
    headerIconBackground: HexColor.fromHex('#000000').withOpacity(0.2),
    headerText: HexColor.fromHex('#FFFFFF'),
    headerSubText: HexColor.fromHex('#FFFFFF').withOpacity(0.6),
    cardBgAsset: 'assets/png/acc_cotainer_dark.png',
    cardBgAnim: 'assets/json/acc_bg_anim.json',
    textColorCharcoalGray: HexColor.fromHex('#373737'),
    chartBlue: HexColor.fromHex('#0066CC'),
    chartGreen: HexColor.fromHex('#4CB140'),
    chartTeal: HexColor.fromHex('#009596'),
    chartViolet: HexColor.fromHex('#5752D1'),
    chartYellow: HexColor.fromHex('#F4C146'),
    chartOrange: HexColor.fromHex('#EC7A08'),
    chartPink: HexColor.fromHex('#FF73B4'),
    backgroundSecondaryColor: HexColor.fromHex('#2D1A23'),
    viewForBalanceColor: HexColor.fromHex('#CFFFEE'),
    demoTestTwo: HexColor.fromHex('#FFFFFF'),
    amountTextColor: HexColor.fromHex('#313131'),
    graphIconColor: HexColor.fromHex('#000000'),
    demoTestOne: HexColor.fromHex('#2D1A23'),
    primaryAltarColor: HexColor.fromHex('#FFFFFF'),
    demoTestThree: HexColor.fromHex('#FFFFFF'),
  );

  // the Purple theme
  static final azure = CustomThemes(
    appLogo: 'assets/svg/mtb_logo.svg',
    themeMode: Brightness.light,
    themeData: ThemeData.light(),
    neoBasePrimary: HexColor.fromHex('#3D319B'),
    neoBaseSecondary: HexColor.fromHex('#184FA9'),
    primary: HexColor.fromHex('#3B397F'),
    secondary: HexColor.fromHex('#1E58B6'),
    headerPrimary: HexColor.fromHex('#270A33'),
    headerSecondary: HexColor.fromHex('#1A868E'),
    cardBoxPrimary: HexColor.fromHex('#F8F8F8'),
    cardBoxBorder: HexColor.fromHex('#000000').withOpacity(0.1),
    listCardPrimary: HexColor.fromHex('#EEEAF4'),
    listCardSecondary: HexColor.fromHex('#FEFFFF'),
    listCardBorder: HexColor.fromHex('#D6CACD'),
    listCardTertiary: HexColor.fromHex('#D8E4E6'),
    listCardTextPrimary: HexColor.fromHex('#47485B'),
    dashboardCardSubTitle: Colors.white,
    textPrimary: HexColor.fromHex('#313131'),
    textSecondary: HexColor.fromHex('#868686'),
    textAccent: const Color.fromRGBO(187, 138, 82, 1),
    backgroundColor: Colors.white,
    topNavigationBarActive: HexColor.fromHex('#F6F6F6'),
    topNavigationBarInactive: HexColor.fromHex('#DCDCDC'),
    topNavigationTextActive: HexColor.fromHex('#5B5B5B'),
    topNavigationTextInactive: HexColor.fromHex('#313131'),
    bottomNavigationBarColor: HexColor.fromHex('#E9F1F2'),
    bottomNavigationTextActive: HexColor.fromHex('#149684'),
    bottomNavigationTextInactive: HexColor.fromHex('#31375E'),
    buttonPrimary: HexColor.fromHex('#3D319B'),
    buttonSecondary: HexColor.fromHex('#184FA9'),
    buttonDisable: HexColor.fromHex('#E8E8E8'),
    success: HexColor.fromHex('#19535F'),
    failed: HexColor.fromHex('#757575'),
    bottomTabPrimary: HexColor.fromHex('#E9F1F2'),
    bottomTabSecondary: HexColor.fromHex('#1A5663'),
    fabPrimary: HexColor.fromHex('#3D319B'),
    fabSecondary: HexColor.fromHex('#184FA9'),
    headerBgAsset: 'assets/png/mtb_theme_logo_secodary.png',
    headerBgSecondaryAsset: 'assets/png/header_m_line_secondary.png',
    dashboardCardTitle: HexColor.fromHex('#FFFFFF'),
    dashboardCardBgSecondary: HexColor.fromHex('#FFFFFF').withOpacity(0.3),
    dashboardTitle: HexColor.fromHex('#3D4491'),
    dashboardText: HexColor.fromHex('#313131'),
    dashboardIcon: HexColor.fromHex('#3B397F'),
    dashboardIconBackgroundPrimary: HexColor.fromHex('#F5F5FF'),
    dashboardIconBackgroundSecondary: HexColor.fromHex('#F5F5FF'),
    headerIcon: HexColor.fromHex('#FFFFFF'),
    headerIconBackground: HexColor.fromHex('#000000').withOpacity(0.2),
    headerText: HexColor.fromHex('#FFFFFF'),
    headerSubText: HexColor.fromHex('#FFFFFF').withOpacity(0.6),
    cardBgAsset: 'assets/png/acc_cotainer_azure.png',
    cardBgAnim: 'assets/json/acc_bg_anim_green.json',
    textColorCharcoalGray: HexColor.fromHex('#373737'),
    chartBlue: HexColor.fromHex('#0066CC'),
    chartGreen: HexColor.fromHex('#4CB140'),
    chartTeal: HexColor.fromHex('#009596'),
    chartViolet: HexColor.fromHex('#5752D1'),
    chartYellow: HexColor.fromHex('#F4C146'),
    chartOrange: HexColor.fromHex('#EC7A08'),
    chartPink: HexColor.fromHex('#FF73B4'),
    backgroundSecondaryColor: HexColor.fromHex('#FFFFFF'),
    viewForBalanceColor: HexColor.fromHex('#053342'),
    demoTestTwo: HexColor.fromHex('#1A515F'),
    amountTextColor: HexColor.fromHex('#313131'),
    graphIconColor: HexColor.fromHex('#FFFFFF'),
    demoTestOne: HexColor.fromHex('#E8E8E8'),
    primaryAltarColor: HexColor.fromHex('#3B397F'),
    demoTestThree: HexColor.fromHex('#000000'),
  );

  static final devine = CustomThemes(
    appLogo: 'assets/svg/mtb_logo.svg',
    themeMode: Brightness.dark,
    themeData: ThemeData.light(),
    neoBasePrimary: HexColor.fromHex('#E88D9E'),
    neoBaseSecondary: HexColor.fromHex('#6B266A'),
    primary: HexColor.fromHex('#8E2B42'),
    secondary: HexColor.fromHex('#BB937D'),
    headerPrimary: HexColor.fromHex('#A9246C'),
    headerSecondary: HexColor.fromHex('#BB937D'),
    cardBoxPrimary: HexColor.fromHex('#F8F8F8'),
    cardBoxBorder: HexColor.fromHex('#000000').withOpacity(0.1),
    listCardPrimary: HexColor.fromHex('#EEEAF4'),
    listCardSecondary: HexColor.fromHex('#FEFFFF'),
    listCardBorder: HexColor.fromHex('#D6CACD'),
    listCardTertiary: HexColor.fromHex('#D8E4E6'),
    listCardTextPrimary: HexColor.fromHex('#47485B'),
    dashboardCardSubTitle: Colors.white,
    textPrimary: Colors.black,
    textSecondary: Colors.black,
    textAccent: const Color.fromRGBO(187, 138, 82, 1),
    backgroundColor: Colors.white,
    topNavigationBarActive: HexColor.fromHex('#F6F6F6'),
    topNavigationBarInactive: HexColor.fromHex('#DCDCDC'),
    topNavigationTextActive: HexColor.fromHex('#5B5B5B'),
    topNavigationTextInactive: HexColor.fromHex('#313131'),
    bottomNavigationBarColor: HexColor.fromHex('#E9F1F2'),
    bottomNavigationTextActive: HexColor.fromHex('#149684'),
    bottomNavigationTextInactive: HexColor.fromHex('#31375E'),
    buttonPrimary: HexColor.fromHex('#E991A1'),
    buttonSecondary: HexColor.fromHex('#913064'),
    buttonDisable: HexColor.fromHex('#E8E8E8'),
    success: HexColor.fromHex('#19535F'),
    failed: HexColor.fromHex('#757575'),
    bottomTabPrimary: HexColor.fromHex('#E9F1F2'),
    bottomTabSecondary: HexColor.fromHex('#1A5663'),
    fabPrimary: HexColor.fromHex('#E88D9E'),
    fabSecondary: HexColor.fromHex('#6B266A'),
    headerBgAsset: 'assets/png/mtb_theme_logo_secodary.png',
    headerBgSecondaryAsset: 'assets/png/header_m_line_secondary.png',
    dashboardCardTitle: HexColor.fromHex('#FFFFFF'),
    dashboardCardBgSecondary: HexColor.fromHex('#FFFFFF').withOpacity(0.3),
    dashboardTitle: HexColor.fromHex('#9E0026'),
    dashboardText: HexColor.fromHex('#313131'),
    dashboardIcon: HexColor.fromHex('#8E2B42'),
    dashboardIconBackgroundPrimary: HexColor.fromHex('#F9F3F6'),
    dashboardIconBackgroundSecondary: HexColor.fromHex('#F9F3F6'),
    headerIcon: HexColor.fromHex('#FFFFFF'),
    headerIconBackground: HexColor.fromHex('#000000').withOpacity(0.2),
    headerText: HexColor.fromHex('#FFFFFF'),
    headerSubText: HexColor.fromHex('#FFFFFF').withOpacity(0.6),
    cardBgAsset: 'assets/png/acc_cotainer_devine.png',
    cardBgAnim: 'assets/json/acc_bg_anim.json',
    textColorCharcoalGray: HexColor.fromHex('#373737'),
    chartBlue: HexColor.fromHex('#0066CC'),
    chartGreen: HexColor.fromHex('#4CB140'),
    chartTeal: HexColor.fromHex('#009596'),
    chartViolet: HexColor.fromHex('#5752D1'),
    chartYellow: HexColor.fromHex('#F4C146'),
    chartOrange: HexColor.fromHex('#EC7A08'),
    chartPink: HexColor.fromHex('#FF73B4'),
    backgroundSecondaryColor: HexColor.fromHex('#FFFFFF'),
    viewForBalanceColor: HexColor.fromHex('#053342'),
    demoTestTwo: HexColor.fromHex('#1A515F'),
    amountTextColor: HexColor.fromHex('#313131'),
    graphIconColor: HexColor.fromHex('#FFFFFF'),
    demoTestOne: HexColor.fromHex('#2D1A23'),
    primaryAltarColor: HexColor.fromHex('#8E2B42'),
    demoTestThree: HexColor.fromHex('#000000'),
  );
}
