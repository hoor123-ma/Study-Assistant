part of 'theme_cubit.dart';

@immutable
abstract class ThemeState {
  const ThemeState();
}

class ThemeInitial extends ThemeState {}

class ChangeThemeState extends ThemeState {
  final ThemeModeState theme;

  const ChangeThemeState({required this.theme});
}
