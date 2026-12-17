import 'package:material_ui/material_ui.dart';
import 'package:my_library/logic/bloc/theme_bloc/theme_bloc.dart';

double get cornerRadius => _cornerRadius!;
double? _cornerRadius;

Color primaryRed = const Color(0xffB73E3E);

class AppTheme {
  static void init(SetThemeState state, BuildContext context) {
    _cornerRadius = 8;
  }
}

class ThemeGetters {
  static Color getSelectionColor(BuildContext context) =>
      Theme.of(context).colorScheme.primary.withValues(alpha: 0.4);
}
