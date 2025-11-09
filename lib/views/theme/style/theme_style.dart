import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class Styles {
  ThemeData themeData(ThemeType type, BuildContext context) {
    switch (type) {
      case ThemeType.neo:
        return setThemeProperty(context: context, theme: CustomThemes.neo);
      case ThemeType.bloom:
        return setThemeProperty(context: context, theme: CustomThemes.bloom);
      case ThemeType.azure:
        return setThemeProperty(context: context, theme: CustomThemes.azure);
      case ThemeType.devine:
        return setThemeProperty(context: context, theme: CustomThemes.devine);
      default:
        return setThemeProperty(context: context, theme: CustomThemes.dark);
    }

    /*switchTheme: SwitchThemeData(
          thumbColor: MaterialStateProperty.resolveWith<Color>(
              (Set<MaterialState> states) {
            if (states.contains(MaterialState.disabled)) {
              return theme.primary.withOpacity(0.5);
            }
            return theme.primary;
          }),
          trackColor: MaterialStateProperty.resolveWith<Color>(
              (Set<MaterialState> states) {
            if (states.contains(MaterialState.disabled)) {
              return theme.primary.withOpacity(0.5);
            }
            return theme.primary.withOpacity(0.5);
          }),
        ),*/
  }

  ThemeData setThemeProperty(
      {required BuildContext context, required CustomThemes theme}) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: theme.themeMode ?? Brightness.light,
    ));
    return ThemeData(
        useMaterial3: false,
        // //new
        primaryColor: theme.primary, // Primary theme color
        scaffoldBackgroundColor: theme.backgroundColor,
        expansionTileTheme: ExpansionTileThemeData(
          iconColor: theme.textPrimary,
          collapsedIconColor: theme.textPrimary,
        ),
        inputDecorationTheme: InputDecorationTheme(
            border: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide:
                  BorderSide(color: theme.primaryAltarColor ?? Colors.grey),
            ),
            errorBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
            ),
            hintStyle: textBody.copyWith(color: Colors.grey.shade400)),
        dropdownMenuTheme: const DropdownMenuThemeData(
            inputDecorationTheme: InputDecorationTheme(
          enabledBorder: UnderlineInputBorder(borderSide: BorderSide.none),
          focusedBorder: UnderlineInputBorder(borderSide: BorderSide.none),
          border: InputBorder.none,
        )),
        //new
        bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: theme.backgroundColor ?? Colors.white,
          modalBackgroundColor: theme.backgroundColor ?? Colors.white,
        ),
        colorScheme: ThemeData()
            .colorScheme
            .copyWith(primary: theme.primary, secondary: theme.secondary),
        // unselectedWidgetColor: Colors.grey,
        canvasColor:
            theme.graphIconColor ?? Theme.of(context).colorScheme.primary,
        textTheme: TextTheme(
          titleLarge: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              color: theme.textPrimary),
          titleMedium: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              color: theme.textPrimary),
          titleSmall: Theme.of(context).textTheme.titleSmall!.copyWith(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              color: theme.textPrimary),
          bodyLarge: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              color: theme.textPrimary),
          bodyMedium: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              color: theme.textPrimary),
          bodySmall: Theme.of(context).textTheme.bodySmall!.copyWith(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              color: theme.textPrimary),
          headlineLarge: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              color: theme.textPrimary),
          headlineMedium: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              color: theme.textPrimary),
          headlineSmall: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              color: theme.textPrimary),
        ),
        // GoogleFonts.montserratTextTheme(Theme.of(context).textTheme),
        primaryTextTheme: TextTheme(
            labelMedium: TextStyle(
                fontFamily: GoogleFonts.urbanist().fontFamily,
                color: theme.textPrimary),
            labelSmall: TextStyle(
                fontFamily: GoogleFonts.urbanist().fontFamily,
                color: theme.textPrimary),
            labelLarge: TextStyle(
                fontFamily: GoogleFonts.urbanist().fontFamily,
                color: theme.textPrimary)),
        elevatedButtonTheme: ElevatedButtonThemeData(
            style: ButtonStyle(
                textStyle: WidgetStatePropertyAll(TextStyle(
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                    color: theme.primary)))),
        tabBarTheme: TabBarTheme(
          labelStyle: TextStyle(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              fontWeight: FontWeight.bold,
              color: theme.topNavigationTextActive ??
                  Theme.of(context).colorScheme.primary),
          unselectedLabelStyle: TextStyle(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              fontWeight: FontWeight.bold,
              color: theme.topNavigationTextInactive ?? Colors.white),
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(4.0),
            color: theme.topNavigationBarActive ?? theme.primary,
          ),
        ),
        appBarTheme: AppBarTheme.of(context).copyWith(
          titleSpacing: 1.2,
          color: theme.secondary,
          titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontFamily: GoogleFonts.urbanist().fontFamily,
              fontSize: 18),
          iconTheme: IconThemeData(
            color: theme.primary, //change your color here
          ),
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness:
                theme.themeMode ?? Brightness.light, // Status bar icon color
          ),
        ),
        /*
        checkboxTheme: CheckboxThemeData(
    fillColor: MaterialStateProperty.resolveWith<Color>((states) {
      if (states.contains(MaterialState.selected)) {
        return Colors.blue; // Selected color
      }
      return Colors.grey; // Deselected color
    }),
    checkColor: MaterialStateProperty.all(Colors.white), // Tick color
  ),


        */
        checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.all(
              theme.graphIconColor), // Active color //Colors.white
          checkColor: WidgetStateProperty.all(
              theme.textPrimary), // Checkmark color // theme.secondary
          // Checkmark color //theme.primaryAltarColor
          side: BorderSide(
              color: theme.textPrimary ??
                  Colors.grey), // Border color for inactive state
        ),
        radioTheme: RadioThemeData(fillColor: WidgetStatePropertyAll(theme.textPrimary)),
        // for iOS
        cupertinoOverrideTheme: CupertinoThemeData(
          primaryColor: theme.secondary,
        ),
        bottomAppBarTheme: BottomAppBarTheme(
          color: theme.secondary,
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: theme.textPrimary,
          selectionColor: theme.textAccent,
          selectionHandleColor: theme.primary,
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(extendedTextStyle: TextStyle(fontFamily: GoogleFonts.urbanist().fontFamily, color: theme.primary)),
        dialogTheme: DialogTheme(titleTextStyle: textLarge.copyWith(color: theme.textPrimary), contentTextStyle: textBody.copyWith(color: theme.textPrimary), backgroundColor: theme.backgroundColor, surfaceTintColor: theme.primary),
        extensions: <ThemeExtension<dynamic>>[theme]);
  }
}

enum ThemeType { dark, neo, bloom, azure, devine }
