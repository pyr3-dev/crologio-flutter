import '../../crologio_ui_library.dart';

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
  static const Color trasparent = Color(0x00000000); // vettedBlue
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
    splashColor: trasparent,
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
      onPrimaryFixed: trasparent,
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
    drawerTheme: DrawerThemeData(shape: Border.all(color: trasparent)),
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
        fontWeight: FontWeight.w600,
      ),
      errorStyle: GoogleFonts.roboto(
        color: errorLight,
        fontSize: AppSizes.s16,
        fontWeight: FontWeight.w600,
      ),

      hintStyle: GoogleFonts.roboto(
        color: onSurfaceVariantLight,
        fontSize: AppSizes.s16,
        fontWeight: FontWeight.w600,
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

    // Switch theme with theme colors
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return onPrimaryLight;
        }
        return Color(0xFFFFFFFF);
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryLight;
        }
        return outlineLight;
      }),
    ),

    // Checkbox theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryLight;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(onPrimaryLight),
      side: BorderSide(color: outlineLight, width: 2.0),
    ),

    // Radio theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryLight;
        }
        return outlineLight;
      }),
    ),

    // Progress indicator theme
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: primaryLight,
      linearTrackColor: surfaceVariantLight,
      circularTrackColor: surfaceVariantLight,
    ),

    // Slider theme
    sliderTheme: SliderThemeData(
      activeTrackColor: primaryLight,
      thumbColor: primaryLight,
      overlayColor: primaryLight.withValues(alpha: 0.12),
      inactiveTrackColor: surfaceVariantLight,
      trackHeight: 4.0,
    ),

    // Tab bar theme
    tabBarTheme: TabBarThemeData(
      labelColor: primaryLight,
      unselectedLabelColor: onSurfaceVariantLight,
      indicatorColor: primaryLight,
      indicatorSize: TabBarIndicatorSize.label,
      labelStyle: GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.w500),
      unselectedLabelStyle: GoogleFonts.roboto(
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Tooltip theme
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: Color(0xFF313033),
        borderRadius: BorderRadius.circular(AppRadius.r10),
      ),
      textStyle: GoogleFonts.roboto(
        color: Color(0xFFF4EFF4),
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    // SnackBar theme
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Color(0xFF313033),
      contentTextStyle: GoogleFonts.roboto(
        color: Color(0xFFF4EFF4),
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      actionTextColor: primaryDark,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
    ),

    // Divider theme
    dividerTheme: DividerThemeData(
      color: outlineLight,
      thickness: 1.0,
      space: 1.0,
    ),
  );

  /// Dark theme with Material Design 3 implementation
  static ThemeData darkTheme = ThemeData(
    scrollbarTheme: ScrollbarThemeData(
      thumbVisibility: WidgetStateProperty.all(false),
      trackVisibility: WidgetStateProperty.all(false),
      interactive: false,
      thickness: WidgetStateProperty.all(0.0),
    ),
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: primaryDark,
      onPrimary: onPrimaryDark,
      primaryContainer: Color(0xFF4F378B),
      onPrimaryContainer: Color(0xFFEADDFF),
      secondary: secondaryDark,
      onSecondary: Color(0xFF332D41),
      secondaryContainer: Color(0xFF4A4458),
      onSecondaryContainer: Color(0xFFE8DEF8),
      tertiary: tertiaryDark,
      onTertiary: Color(0xFF492532),
      tertiaryContainer: Color(0xFF633B48),
      onTertiaryContainer: Color(0xFFFFD8E4),
      error: errorDark,
      onError: Color(0xFF690005),
      errorContainer: Color(0xFF93000A),
      onErrorContainer: Color(0xFFFFDAD6),
      surface: surfaceDark,
      onSurface: onSurfaceDark,
      surfaceContainerHighest: surfaceVariantDark,
      onSurfaceVariant: onSurfaceVariantDark,
      outline: outlineDark,
      outlineVariant: Color(0xFF49454F),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFFE6E1E5),
      onInverseSurface: Color(0xFF313033),
      inversePrimary: primaryLight,
      surfaceTint: primaryDark,
    ),
    scaffoldBackgroundColor: backgroundDark,

    // Card theme with minimal elevation
    cardTheme: CardThemeData(
      color: surfaceContainerDark,
      elevation: 1.0,
      surfaceTintColor: primaryDark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
    ),

    // Bottom navigation with adaptive colors
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: surfaceDark,
      selectedItemColor: primaryDark,
      unselectedItemColor: onSurfaceVariantDark,
      type: BottomNavigationBarType.fixed,
      elevation: 3.0,
    ),

    // Floating action button with maximum elevation
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primaryDark,
      foregroundColor: onPrimaryDark,
      elevation: 3.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
    ),

    // Button themes with consistent styling
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: onPrimaryDark,
        backgroundColor: primaryDark,
        elevation: 1.0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        textStyle: GoogleFonts.roboto(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryDark,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        side: BorderSide(color: outlineDark),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        textStyle: GoogleFonts.roboto(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryDark,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        textStyle: GoogleFonts.roboto(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),

    // Typography with roboto font family
    textTheme: _buildTextTheme(isLight: false),

    // Input decoration with focused states
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceContainerDark,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: outlineDark),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: outlineDark),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: primaryDark, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: errorDark),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: errorDark, width: 2.0),
      ),
      labelStyle: GoogleFonts.roboto(
        color: onSurfaceVariantDark,
        fontSize: 20,
        fontWeight: FontWeight.w400,
      ),
      hintStyle: GoogleFonts.roboto(
        color: onSurfaceVariantDark,
        fontSize: 20,
        fontWeight: FontWeight.w400,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),

    // Switch theme with theme colors
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return onPrimaryDark;
        }
        return Color(0xFF313033);
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryDark;
        }
        return outlineDark;
      }),
    ),

    // Checkbox theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryDark;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(onPrimaryDark),
      side: BorderSide(color: outlineDark, width: 2.0),
    ),

    // Radio theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryDark;
        }
        return outlineDark;
      }),
    ),

    // Progress indicator theme
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: primaryDark,
      linearTrackColor: surfaceVariantDark,
      circularTrackColor: surfaceVariantDark,
    ),

    // Slider theme
    sliderTheme: SliderThemeData(
      activeTrackColor: primaryDark,
      thumbColor: primaryDark,
      overlayColor: primaryDark.withValues(alpha: 0.12),
      inactiveTrackColor: surfaceVariantDark,
      trackHeight: 4.0,
    ),

    // Tab bar theme
    tabBarTheme: TabBarThemeData(
      labelColor: primaryDark,
      unselectedLabelColor: onSurfaceVariantDark,
      indicatorColor: primaryDark,
      indicatorSize: TabBarIndicatorSize.label,
      labelStyle: GoogleFonts.roboto(fontSize: 14, fontWeight: FontWeight.w500),
      unselectedLabelStyle: GoogleFonts.roboto(
        fontSize: AppSizes.s14,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Tooltip theme
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: Color(0xFFE6E1E5),
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: GoogleFonts.roboto(
        color: Color(0xFF313033),
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    // SnackBar theme
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Color(0xFFE6E1E5),
      contentTextStyle: GoogleFonts.roboto(
        color: Color(0xFF313033),
        fontSize: AppSizes.s14,
        fontWeight: FontWeight.w400,
      ),
      actionTextColor: primaryLight,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
    ),

    // Divider theme
    dividerTheme: DividerThemeData(
      color: outlineDark,
      thickness: 1.0,
      space: 1.0,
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
