import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/utils/service_locator.dart';

part 'theme_state.dart';

enum ThemeModeState { light, dark, system }

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeInitial());
  ThemeModeState currentTheme = ThemeModeState.system;

  Future<void> setTheme(ThemeModeState theme) async {
    currentTheme = theme;
    emit(ChangeThemeState(theme: theme));
    await getIt<SharedPreferencesService>().set(themeKey, theme.name);
  }

  void loadTheme() {
    final cachedTheme = getIt<SharedPreferencesService>().get(themeKey);
    if (cachedTheme != null) {
      currentTheme = ThemeModeState.values.firstWhere(
        (element) => element.name == cachedTheme,
        orElse: () => ThemeModeState.system,
      );
    }
    emit(ChangeThemeState(theme: currentTheme));
  }

  ThemeMode getTheme() {
    switch (currentTheme) {
      case ThemeModeState.dark:
        return ThemeMode.dark;
      case ThemeModeState.light:
        return ThemeMode.light;
      default:
        return ThemeMode.system;
    }
  }
}
