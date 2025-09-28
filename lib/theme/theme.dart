import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/theme/colors.dart';

// 1. Define TextTheme
final TextTheme appTextTheme = TextTheme(
  displayLarge: GoogleFonts.notoSans(fontSize: 57, fontWeight: FontWeight.bold),
  titleLarge: GoogleFonts.notoSans(fontSize: 22, fontWeight: FontWeight.w500),
  bodyMedium: GoogleFonts.notoSans(fontSize: 14),
  labelLarge: GoogleFonts.notoSans(fontSize: 16, fontWeight: FontWeight.w500), // For button text
);

// 2. Generate Light ColorScheme from seed
final lightColorScheme = ColorScheme.fromSeed(
  seedColor: classicBluePrimary,
  brightness: Brightness.light,
  primary: classicBluePrimary,
  onPrimary: functionalWhite,
  secondary: classicBlueMediumDark,
  onSecondary: functionalWhite,
  surface: functionalLinen, // #EBEAEA
  onSurface: functionalDeepEarth,
);

// 3. Generate Dark ColorScheme from seed
final darkColorScheme = ColorScheme.fromSeed(
  seedColor: classicBluePrimary,
  brightness: Brightness.dark,
  primary: classicBlueLight,
  onPrimary: functionalDeepEarth,
  secondary: classicBlueMediumLight,
  onSecondary: functionalDeepEarth,
  surface: const Color(0xFF08264f), // Custom dark background
  onSurface: functionalLinen,
);

// 4. Create Light ThemeData
final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  colorScheme: lightColorScheme,
  scaffoldBackgroundColor: lightColorScheme.surface,
  textTheme: appTextTheme.apply(bodyColor: lightColorScheme.onSurface, displayColor: lightColorScheme.onSurface),
  appBarTheme: AppBarTheme(
    backgroundColor: lightColorScheme.primary,
    foregroundColor: lightColorScheme.onPrimary,
    titleTextStyle: appTextTheme.titleLarge?.copyWith(color: lightColorScheme.onPrimary),
    elevation: 0,
    centerTitle: true,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: lightColorScheme.onPrimary,
      backgroundColor: lightColorScheme.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: appTextTheme.labelLarge,
    ),
  ),
  cardTheme: CardThemeData(
    color: lightColorScheme.surface,
    elevation: 1,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: lightColorScheme.surface,
    selectedItemColor: lightColorScheme.primary,
    unselectedItemColor: Colors.grey.shade600,
  ),
);

// 5. Create Dark ThemeData
final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: darkColorScheme,
  scaffoldBackgroundColor: darkColorScheme.surface,
  textTheme: appTextTheme.apply(bodyColor: darkColorScheme.onSurface, displayColor: darkColorScheme.onSurface),
  appBarTheme: AppBarTheme(
    backgroundColor: darkColorScheme.surface, // Use surface for dark app bar
    foregroundColor: darkColorScheme.onSurface,
    titleTextStyle: appTextTheme.titleLarge?.copyWith(color: darkColorScheme.onSurface),
    elevation: 0,
    centerTitle: true,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: darkColorScheme.onPrimary,
      backgroundColor: darkColorScheme.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: appTextTheme.labelLarge,
    ),
  ),
  cardTheme: CardThemeData(
    color: darkColorScheme.surface,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: darkColorScheme.surface,
    selectedItemColor: darkColorScheme.primary,
    unselectedItemColor: Colors.grey.shade400,
  ),
);
