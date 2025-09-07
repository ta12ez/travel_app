part of 'main_bloc.dart';

@immutable
sealed class MainState extends Equatable{}

final class MainInitial extends MainState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class ChangeNaveBarState extends MainState {
 final int page;
 ChangeNaveBarState({required this.page});
  @override
  // TODO: implement props
  List<Object?> get props => [page];

}
class ChangeLanguageState extends MainState {
  final Locale locale;
  ChangeLanguageState({required this.locale});
  @override
  // TODO: implement props
  List<Object?> get props => [locale];

}
class ChangeThemeState extends MainState {
  final ThemeMode themeMode;
   ChangeThemeState({required this.themeMode});

  @override
  // TODO: implement props
  List<Object?> get props => [themeMode];
}
class GetUnReadNotificationSuccessState extends MainState {
  final int unReadNotifications;

  GetUnReadNotificationSuccessState({required this.unReadNotifications});

  @override
  List<Object> get props => [unReadNotifications];

}

class GetUnReadNotificationLoadingState extends MainState {
  @override
  List<Object> get props => [];
}
class GetUnReadNotificationErrorState extends MainState {
  @override
  List<Object> get props => [];
}