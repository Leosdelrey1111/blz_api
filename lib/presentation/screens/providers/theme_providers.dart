import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:hello_app/config/theme/app_theme.dart';

//COMMENT:  Listado de colores inmutables
final colorListProvider = Provider((ref) => colorList);

//COMMENT:  Un boolean para controlar el modo oscuro
final isDarkModeProvider = StateProvider((ref) => false);

//COMMENT:  Integer para controlar el color seleccionado
final selectedColorProvider = StateProvider((ref) => 0);

final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, AppTheme>(
  (ref) => ThemeNotifier(),
);

//COMMENT:  Controller ó Notifier

class ThemeNotifier extends StateNotifier<AppTheme> {
  ThemeNotifier() : super(AppTheme());

  void toggleDarkMode() {
    state = state.copyWith(isDarkMode: !state.isDarkMode);
  }

  void changeColorIndex(int colorIndex) {
    state = state.copyWith(selectedColor: colorIndex);
  }
}
