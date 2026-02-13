// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Crologio Material 3 Complete Theme Configuration with Google Fonts
/// This theme file includes all colors, typography, and component styles
/// extracted from the Figma design with M3 Design Kit

class CrologioTheme {
  // ============= COLOR PALETTE =============
  // Primary Colors
  static const Color primaryColor = Color(0xFF104B6B); // M3/primary
  static const Color onPrimaryColor = Color(0xFFFFFFFF); // M3/onPrimary
  static const Color primaryContainerColor = Color(
    0xFFD8E4FF,
  ); // M3/primaryContainer
  static const Color onPrimaryContainerColor = Color(
    0xFF001052,
  ); // M3/onPrimaryContainer

  // Secondary Colors
  static const Color secondaryColor = Color(0xFFF9FF52); // M3/secondary
  static const Color onSecondaryColor = Color(0xFFFFFFFF); // M3/onSecondary
  static const Color secondaryContainerColor = Color(
    0xFFD3E4FF,
  ); // M3/secondaryContainer
  static const Color onSecondaryContainerColor = Color(
    0xFF001A47,
  ); // M3/onSecondaryContainer

  // Tertiary Colors
  static const Color tertiaryColor = Color(0xFF3C1933); // M3/tertiary
  static const Color onTertiaryColor = Color(0xFFFFFFFF); // M3/onTertiary
  static const Color tertiaryContainerColor = Color(
    0xFFD9E2FF,
  ); // M3/tertiaryContainer
  static const Color onTertiaryContainerColor = Color(
    0xFF001959,
  ); // M3/onTertiaryContainer

  // Surface Colors
  static const Color surfaceColor = Color(0xFFFAFBFE); // M3/surface
  static const Color onSurfaceColor = Color(0xFF191C1F); // M3/onSurface
  static const Color surfaceVariantColor = Color(
    0xFFE6EFFE,
  ); // M3/surfaceVariant
  static const Color onSurfaceVariantColor = Color(
    0xFF49454E,
  ); // M3/onSurfaceVariant

  // Error Colors
  static const Color errorColor = Color(0xFFB3261E); // M3/error
  static const Color onErrorColor = Color(0xFFFFFFFF); // M3/onError
  static const Color errorContainerColor = Color(
    0xFFF9DEDC,
  ); // M3/errorContainer
  static const Color onErrorContainerColor = Color(
    0xFF410E0B,
  ); // M3/onErrorContainer

  // Outline Colors
  static const Color outlineColor = Color(0xFF79747E); // M3/outline
  static const Color outlineVariantColor = Color(
    0xFFCAC7D0,
  ); // M3/outlineVariant

  // Background & Scrim
  static const Color backgroundColorLight = Color(
    0xFFFAFBFE,
  ); // M3/background Light
  static const Color backgroundColorDark = Color(
    0xFF191C1F,
  ); // M3/background Dark
  static const Color scrimColor = Color(0xFF000000); // M3/scrim

  // Semantic Colors
  static const Color successColor = Color(0xFF008A2E); // Success
  static const Color warningColor = Color(0xFFFFC107); // Warning
  static const Color infoColor = Color(0xFF1F77F3); // Info
  static const Color purple50 = Color(0xFFFAF5FF);
  static const Color purple100 = Color(0xFFF3E8FF);
  static const Color purple200 = Color(0xFFE9D5FF);
  static const Color purple300 = Color(0xFFD8B4FE);
  static const Color purple400 = Color(0xFFC084FC);
  static const Color purple500 = Color(0xFFA855F7);
  static const Color purple600 = Color(0xFF9333EA);
  static const Color purple700 = Color(0xFF8200DB);
  static const Color purple750 = Color(0xFF6B21A8);
  static const Color purple800 = Color(0xFF6B21A8);
  static const Color purple900 = Color(0xFF581C87);
  static const Color purple950 = Color(0xFF3B0764);

  // State Colors
  static const Color disabledColor = Color(0xFFB3B3B3); // Disabled
  static const Color hoverColor = Color(0xFF1F77F3); // Hover overlay

  // ============= TYPOGRAPHY WITH GOOGLE FONTS =============
  // Display Styles (Large headings)
  static TextStyle displayLarge = GoogleFonts.roboto(
    fontSize: 57,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
    height: 1.12,
  );

  static TextStyle displayMedium = GoogleFonts.roboto(
    fontSize: 45,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.16,
  );

  static TextStyle displaySmall = GoogleFonts.roboto(
    fontSize: 36,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.22,
  );

  // Headline Styles
  static TextStyle headlineLarge = GoogleFonts.roboto(
    fontSize: 32,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.25,
  );

  static TextStyle headlineMedium = GoogleFonts.roboto(
    fontSize: 28,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.29,
  );

  static TextStyle headlineSmall = GoogleFonts.roboto(
    fontSize: 24,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.33,
  );

  // Title Styles
  static TextStyle titleLarge = GoogleFonts.roboto(
    fontSize: 22,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.27,
  );

  static TextStyle titleMedium = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
    height: 1.5,
  );

  static TextStyle titleSmall = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
  );

  // Body Styles
  static TextStyle bodyLarge = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
    height: 1.5,
  );

  static TextStyle bodyMedium = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    height: 1.43,
  );

  static TextStyle bodySmall = GoogleFonts.roboto(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    height: 1.33,
  );

  // Label Styles
  static TextStyle labelLarge = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
  );

  static TextStyle labelMedium = GoogleFonts.roboto(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.33,
  );

  static TextStyle labelSmall = GoogleFonts.roboto(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.45,
  );

  // ============= THEME DATA =============
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      dividerColor: Colors.transparent,
      // Color Scheme
      colorScheme: ColorScheme.light(
        primary: primaryColor, // M3/primary
        onPrimary: onPrimaryColor, // M3/onPrimary
        primaryContainer: primaryContainerColor, // M3/primaryContainer
        onPrimaryContainer: onPrimaryContainerColor, // M3/onPrimaryContainer
        secondary: secondaryColor, // M3/secondary
        onSecondary: onSecondaryColor, // M3/onSecondary
        secondaryContainer: secondaryContainerColor, // M3/secondaryContainer
        onSecondaryContainer:
            onSecondaryContainerColor, // M3/onSecondaryContainer
        tertiary: tertiaryColor, // M3/tertiary
        onTertiary: onTertiaryColor, // M3/onTertiary
        tertiaryContainer: tertiaryContainerColor, // M3/tertiaryContainer
        onTertiaryContainer: onTertiaryContainerColor, // M3/onTertiaryContainer
        error: errorColor, // M3/error
        onError: onErrorColor, // M3/onError
        errorContainer: errorContainerColor, // M3/errorContainer
        onErrorContainer: onErrorContainerColor, // M3/onErrorContainer
        background: backgroundColorLight, // M3/background
        onBackground: onSurfaceColor, // M3/onBackground
        surface: surfaceColor, // M3/surface
        onSurface: onSurfaceColor, // M3/onSurface
        surfaceVariant: surfaceVariantColor, // M3/surfaceVariant
        onSurfaceVariant: onSurfaceVariantColor, // M3/onSurfaceVariant
        outline: outlineColor, // M3/outline
        outlineVariant: outlineVariantColor, // M3/outlineVariant
        scrim: scrimColor, // M3/scrim
      ),

      // App Bar Theme - Ag M3/appBar
      appBarTheme: AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: onPrimaryColor,
        elevation: 4,
        centerTitle: false,
        titleTextStyle: titleLarge.copyWith(color: onPrimaryColor),
        iconTheme: const IconThemeData(color: onPrimaryColor),
        surfaceTintColor: primaryColor,
      ),

      // Text Theme
      textTheme: TextTheme(
        displayLarge: displayLarge, // Ag M3/display/large
        displayMedium: displayMedium, // Ag M3/display/medium
        displaySmall: displaySmall, // Ag M3/display/small
        headlineLarge: headlineLarge, // Ag M3/headline/large (B)
        headlineMedium: headlineMedium, // Ag M3/headline/medium
        headlineSmall: headlineSmall, // Ag M3/headline/small
        titleLarge: titleLarge, // Ag M3/title/large
        titleMedium: titleMedium, // Ag M3/title/medium
        titleSmall: titleSmall, // Ag M3/title/small
        bodyLarge: bodyLarge, // Ag M3/body/large
        bodyMedium: bodyMedium, // Ag M3/body/medium
        bodySmall: bodySmall, // Ag M3/body/small
        labelLarge: labelLarge, // Ag M3/label/large
        labelMedium: labelMedium, // Ag M3/label/medium
        labelSmall: labelSmall, // Ag M3/label/small
      ),

      // Input Decoration Theme - Ag M3/input
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceVariantColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: outlineColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: outlineVariantColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: errorColor, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: disabledColor),
        ),
        labelStyle: bodyMedium.copyWith(color: onSurfaceVariantColor),
        hintStyle: bodyMedium.copyWith(color: outlineVariantColor),
        errorStyle: labelMedium.copyWith(color: errorColor),
      ),

      // Elevated Button Theme - Ag M3/button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: onPrimaryColor,
          elevation: 3,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: labelLarge.copyWith(color: onPrimaryColor),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          textStyle: labelLarge,
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(color: outlineColor),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: labelLarge,
        ),
      ),

      // Icon Button Theme
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: primaryColor,
          iconSize: 24,
        ),
      ),

      // Card Theme - Ag M3/container
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 1,
        margin: const EdgeInsets.all(0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: primaryContainerColor,
        labelStyle: labelMedium.copyWith(color: onPrimaryContainerColor),
        side: const BorderSide(color: outlineVariantColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: surfaceColor,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: headlineSmall.copyWith(color: onSurfaceColor),
        contentTextStyle: bodyMedium.copyWith(color: onSurfaceColor),
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surfaceColor,
        elevation: 16,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),

      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: onPrimaryColor,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      // Progress Indicator Theme
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primaryColor,
        linearTrackColor: primaryContainerColor,
        circularTrackColor: primaryContainerColor,
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: outlineVariantColor,
        thickness: 1,
        space: 16,
      ),

      // Switch Theme
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primaryColor;
          }
          return onSurfaceColor;
        }),
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primaryColor.withValues(alpha: 0.5);
          }
          return outlineVariantColor;
        }),
      ),

      // Checkbox Theme
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primaryColor;
          }
          return surfaceVariantColor;
        }),
        // borderSide: const BorderSide(color: outlineColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
      ),

      // Radio Theme
      radioTheme: RadioThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primaryColor;
          }
          return onSurfaceVariantColor;
        }),
      ),

      // Scaffold Background
      scaffoldBackgroundColor: backgroundColorLight,

      // Snackbar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: onSurfaceColor,
        contentTextStyle: bodyMedium.copyWith(color: surfaceColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        elevation: 6,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      colorScheme: ColorScheme.dark(
        primary: Color(0xFFB0C9FF), // Primary Light
        onPrimary: Color(0xFF002074),
        primaryContainer: Color(0xFF004DB8),
        onPrimaryContainer: Color(0xFFD8E4FF),
        secondary: Color(0xFFA8CEEA),
        onSecondary: Color(0xFF003269),
        secondaryContainer: Color(0xFF004A90),
        onSecondaryContainer: Color(0xFFD3E4FF),
        tertiary: Color(0xFFB3D4FF),
        onTertiary: Color(0xFF002E7A),
        tertiaryContainer: Color(0xFF0047B5),
        onTertiaryContainer: Color(0xFFD9E2FF),
        error: Color(0xFFF2B8B5),
        onError: Color(0xFF601410),
        errorContainer: Color(0xFF8C1D18),
        onErrorContainer: Color(0xFFF9DEDC),
        background: backgroundColorDark,
        onBackground: Color(0xFFE6E0E9),
        surface: Color(0xFF191C1F),
        onSurface: Color(0xFFE6E0E9),
        surfaceVariant: Color(0xFF49454E),
        onSurfaceVariant: Color(0xFFCAC7D0),
        outline: Color(0xFF938F99),
        outlineVariant: Color(0xFF49454E),
        scrim: scrimColor,
      ),
      scaffoldBackgroundColor: backgroundColorDark,
    );
  }
}

/// Extension for easy typography access
extension TypographyExt on BuildContext {
  TextTheme get typography => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
}

/* import '../export.dart';

/// A class that contains all theme configurations for the application.
/// Implements Adaptive Minimalism design with Systematic Duality color approach.
class AppTheme {
  AppTheme._();

  // Material Design 3 Color Specifications
  static const Color primaryLight = Color(0xFF104B6B); // byzantineBlue
  static const Color secondaryLight = Color(0xFFF9FF52); // yellow
  static const Color onSecondaryLight = Color(0xFFE5F0FF); // aliceBlue
  static const Color surfaceLight = Color(0xFFF4F7FE); // onboardingBlue
  static const Color tertiaryLight = Color(0xFF63D7DA); //robbinEggBlue
  static const Color backgroundLight = Color(0xFFF4F7FE); // onboardingBlue
  static const Color errorLight = Color(0xFFA84747); // errorRed
  static const Color onPrimaryLight = Color(0xFFFFFFFF); // white
  static const Color onSurfaceLight = Color(0xFF1D1D1D); // black
  static const Color onPrimaryContainerLight = Color(0xFFE6E6E6); // lightGrey
  static const Color borderLight = Color(0xFFA09F9F); // steel grey
  static const Color primaryContainerLight = Color(
    0xFF918DEC,
  ); // tropicalIndigo
  static const Color outlineLight = Color(0xFF626262); //intenseGrey
  static const Color surfaceVariantLight = Color(0xFFA0A9F9); // steelGrey
  static const Color onErrorLight = Color(0xFFDE89C7); // endorsedPink
  static const Color secondaryContainerLight = Color(0xFFA98847); // burntYellow
  static const Color scrimLight = Color(0xFF667DD0); // vettedBlue
  static const Color colorBlack = Color(0x00000000); // black
  static const Color onSecondaryContainerLight = Color(
    0xFF528557,
  ); // successGreen

  // Dark theme colors with proper contrast ratios
  static const Color primaryDark = Color(0xFFD0BCFF);
  static const Color secondaryDark = Color(0xFFCCC2DC);
  static const Color tertiaryDark = Color(0xFFEFB8C8);
  static const Color surfaceDark = Color(0xFF1C1B1F);
  static const Color backgroundDark = Color(0xFF1C1B1F);
  static const Color errorDark = Color(0xFFFFB4AB);
  static const Color onPrimaryDark = Color(0xFF371E73);
  static const Color onSurfaceDark = Color(0xFFE6E1E5);
  static const Color outlineDark = Color(0xFF938F99);
  static const Color surfaceVariantDark = Color(0xFF49454F);

  // Additional semantic colors
  static const Color surfaceContainerLight = Color(0xFFF3EDF7);
  static const Color surfaceContainerDark = Color(0xFF1D1D1D);
  static const Color onSurfaceVariantLight = Color(0xFF000000);
  static const Color onSurfaceVariantDark = Color(0xFFCAC4D0);

  static LinearGradient titleTextGradient = const LinearGradient(
    colors: [Color(0xFF00B5CC), Color(0xFF928DF3)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  /// Light theme with Material Design 3 implementation
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    // Your existing theme properties
    scrollbarTheme: ScrollbarThemeData(
      thumbVisibility: WidgetStateProperty.all(false),
      trackVisibility: WidgetStateProperty.all(false),
      interactive: false,
      thickness: WidgetStateProperty.all(0.0),
    ),
    splashColor: colorBlack,
    hoverColor: Colors.transparent,
    highlightColor: Colors.transparent,
    primaryColor: primaryLight,
    iconTheme: IconThemeData(
      color: onSurfaceLight, // white
      size: AppSizes.s22,
    ),

    // brightness: Brightness.light,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: primaryLight, // byzantineBlue
      onPrimary: onPrimaryLight, //white
      primaryContainer: primaryContainerLight, // tropicalIndigo
      onPrimaryContainer: onPrimaryContainerLight, //lightGrey
      secondary: secondaryLight, // deftBlue
      onSecondary: onSecondaryLight, // aliceBlue
      secondaryContainer: secondaryContainerLight, // burntYellow
      onSecondaryContainer: onSecondaryContainerLight, //successGreen
      tertiary: tertiaryLight, //robbinEggBlue
      onTertiary: onPrimaryLight, //white
      scrim: scrimLight, //vettedBlue
      inversePrimary: primaryLight,
      surfaceTint: primaryLight,
      error: errorLight, // errorRed
      onError: onPrimaryLight, // white
      surface: surfaceLight, // onboardingBlue
      onSurface: onSurfaceLight, //black
      onPrimaryFixed: colorBlack,
      surfaceContainerHighest: surfaceVariantLight, //steelGrey
      onSurfaceVariant: onSurfaceVariantLight, // pure black
      outline: outlineLight, //intenseGrey
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      tertiaryContainer: Color(0xFFFFD8E4),
      onTertiaryContainer: Color(0xFF31111D),
      outlineVariant: Color(0xFFCAC4D0),
      shadow: Color(0xFF000000),
      inverseSurface: Color(0xFF313033),

      onInverseSurface: Color(0xFFF4EFF4),
    ),
    drawerTheme: DrawerThemeData(shape: Border.all(color: colorBlack)),
    scaffoldBackgroundColor: surfaceLight, //onboardingBlue
    // Card theme with minimal elevation
    cardTheme: CardThemeData(
      color: surfaceContainerLight,
      elevation: AppSizes.s1,
      surfaceTintColor: primaryLight,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
    ),

    // Bottom navigation with adaptive colors
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: secondaryLight,
      selectedItemColor: onPrimaryLight,
      unselectedItemColor: onPrimaryLight,
      type: BottomNavigationBarType.fixed,
      elevation: AppSizes.s3,
    ),

    // Floating action button with maximum elevation
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primaryLight,
      foregroundColor: onPrimaryLight,
      elevation: AppSizes.s3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.r16),
      ),
    ),

    // Button themes with consistent styling
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: onPrimaryLight,
        backgroundColor: primaryLight,
        elevation: AppSizes.s1,
        padding: EdgeInsets.symmetric(
          horizontal: Insets.i24,
          vertical: Insets.i12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r20),
        ),
        textStyle: GoogleFonts.roboto(
          fontSize: AppSizes.s14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryLight,
        padding: EdgeInsets.symmetric(
          horizontal: Insets.i24,
          vertical: Insets.i16,
        ),
        side: BorderSide(color: outlineLight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r20),
        ),
        textStyle: GoogleFonts.roboto(
          fontSize: AppSizes.s14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    // Typography with roboto font family
    textTheme: _buildTextTheme(isLight: true),

    // Input decoration with focused states
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceContainerLight,
      border: InputBorder.none,
      labelStyle: GoogleFonts.roboto(
        color: onSurfaceVariantLight,
        fontSize: AppSizes.s16,
        fontWeight: FontWeight.w400,
      ),
      errorStyle: GoogleFonts.roboto(
        color: errorLight,
        fontSize: AppSizes.s16,
        fontWeight: FontWeight.w400,
      ),

      hintStyle: GoogleFonts.roboto(
        color: onSurfaceVariantLight,
        fontSize: AppSizes.s16,
        fontWeight: FontWeight.w400,
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: Insets.i16,
        vertical: Insets.i16,
      ),
      // outlineBorder: BorderSide(color: borderLight),
      // enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: borderLight)),
      // focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: borderLight)),
      // disabledBorder: OutlineInputBorder(borderSide: BorderSide(color: borderLight))
    ),
  );

  /// Helper method to build text theme with roboto font family
  static TextTheme _buildTextTheme({required bool isLight}) {
    final Color textColor = isLight ? onSurfaceLight : onSurfaceDark;

    return TextTheme(
      // Headline styles
      //H1 Mobile
      headlineLarge: GoogleFonts.roboto(
        fontSize: AppSizes.s24,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),

      //H2 Mobile
      headlineMedium: GoogleFonts.roboto(
        fontSize: AppSizes.s22,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      //H3 Mobile
      headlineSmall: GoogleFonts.roboto(
        fontSize: AppSizes.s20,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),

      // Title styles
      //H4 Mobile
      titleLarge: GoogleFonts.roboto(
        fontSize: AppSizes.s18,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      //P1 MobiletitleMedium
      titleMedium: GoogleFonts.roboto(
        fontSize: AppSizes.s16,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      //P2 Mobile
      titleSmall: GoogleFonts.roboto(
        fontSize: AppSizes.s16,
        fontWeight: FontWeight.w400,
        color: textColor,
      ),

      // Body styles for readable text
      bodyLarge: GoogleFonts.roboto(
        fontSize: AppSizes.s16,
        fontWeight: FontWeight.w400,
        color: textColor,
        letterSpacing: 0.5,
      ),
      //P3 Mobile
      bodyMedium: GoogleFonts.roboto(
        fontSize: AppSizes.s14,
        fontWeight: FontWeight.w500,
        color: textColor,
      ),

      //inline link mobile
      bodySmall: GoogleFonts.roboto(
        fontSize: AppSizes.s14,
        fontWeight: FontWeight.w400,
        color: textColor,
      ),
      // Display styles for large headings
      displayLarge: GoogleFonts.roboto(
        fontSize: AppSizes.s57,
        fontWeight: FontWeight.w400,
        color: textColor,
        letterSpacing: -0.25,
      ),
      displayMedium: GoogleFonts.roboto(
        fontSize: AppSizes.s45,
        fontWeight: FontWeight.w400,
        color: textColor,
      ),
      displaySmall: GoogleFonts.roboto(
        fontSize: AppSizes.s36,
        fontWeight: FontWeight.w400,
        color: textColor,
      ),
      // Label styles for UI elements
      labelLarge: GoogleFonts.roboto(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textColor,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.roboto(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textColor,
        letterSpacing: 0.5,
      ),
      labelSmall: GoogleFonts.roboto(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: textColor,
        letterSpacing: 0.5,
      ),
    );
  }

  /// Get monospace text style for data display
  static TextStyle getMonospaceStyle({
    required bool isLight,
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
  }) {
    final Color textColor = isLight ? onSurfaceLight : onSurfaceDark;
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: textColor,
    );
  }
}
 */
