part of 'main_bloc.dart';

@immutable
sealed class MainEvent extends Equatable {}

class ChangeNaveBarEvent extends MainEvent {
  final int page;

  ChangeNaveBarEvent({required this.page});

  @override
  List<Object> get props => [page];
}
class ChangeLanguageEvent extends MainEvent {
  final Locale locale;

  ChangeLanguageEvent({required this.locale});

  @override
  List<Object> get props => [locale];
}

class ChangeThemeEvent extends MainEvent {
  final ThemeMode themeMode;
   ChangeThemeEvent({required this.themeMode});

  @override
  // TODO: implement props
  List<Object?> get props => [themeMode];
}
class GetUnReadNotificationEvent extends MainEvent {
  @override
  List<Object> get props => [];
}
