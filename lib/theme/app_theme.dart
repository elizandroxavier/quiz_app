import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData get claro => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaria,
      brightness: Brightness.light,
    ),
  );

  static ThemeData get escuro => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaria,
      brightness: Brightness.dark,
      onPrimary: const Color(0xFF121218),
    ),
  );
}
