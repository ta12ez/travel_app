part of 'trip_detils_bloc.dart';

@immutable
sealed class TripDetilsState extends Equatable{}

final class TripDetilsInitial extends TripDetilsState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class ChangeRestourantVisabiltyState extends TripDetilsState{
 final bool isVisabilty;
 ChangeRestourantVisabiltyState( {required this.isVisabilty,});
  @override
  // TODO: implement props
  List<Object?> get props => [isVisabilty];
}
class ChangeHotileVisabiltyState extends TripDetilsState{
  final bool isVisabilty;
  ChangeHotileVisabiltyState( {required this.isVisabilty,});
  @override
  // TODO: implement props
  List<Object?> get props => [isVisabilty];
}
class ChangeActivityVisabiltyState extends TripDetilsState{
  final bool isVisabilty;
  ChangeActivityVisabiltyState( {required this.isVisabilty,});
  @override
  // TODO: implement props
  List<Object?> get props => [isVisabilty];
}
class GetDetailesSiteLoadingState extends TripDetilsState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetDetailesSiteSuccessState extends TripDetilsState{
  SiteDetailesModel site;
  GetDetailesSiteSuccessState({required this.site});
  @override
  // TODO: implement props
  List<Object?> get props => [site];
}
class GetDetailesSiteErrorState extends TripDetilsState{
  String message;
  GetDetailesSiteErrorState({required this.message});
  @override
  // TODO: implement props
  List<Object?> get props => [message];
}
// class GetLatestSiteWithOffersSuccessState extends TripDetilsState{
//   List<DitailesSiteModelSiteModel> latestSitesWithDiscount;
//   GetLatestSiteWithOffersSuccessState({required this.latestSitesWithDiscount});
//   @override
//   // TODO: implement props
//   List<Object?> get props => [latestSitesWithDiscount];
// }
// class GetLatestSiteWithOffersLoadingState extends TripDetilsState{
//   @override
//   // TODO: implement props
//   List<Object?> get props => [];
// }
// class GetLatestSiteWithOffersErorrState extends TripDetilsState{
//   String massege;
//   GetLatestSiteWithOffersErorrState({required this.massege});
//   @override
//   // TODO: implement props
//   List<Object?> get props => [massege];
// }
class SendRatingSuccessState extends TripDetilsState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class SendRatingErrorState extends TripDetilsState {
  final String error;
  SendRatingErrorState({required this.error});

  @override
  // TODO: implement props
  List<Object?> get props => [error];
}
class SendRatingLoadingState extends TripDetilsState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
// class FavoriteSuccessState extends TripDetilsState{
//   FavoriteSuccessState();
//   @override
//   // TODO: implement props
//   List<Object?> get props => [];
// }
// class FavoriteLoadingState extends TripDetilsState{
//   @override
//   // TODO: implement props
//   List<Object?> get props => [];
// }
// class FavoriteErorrState extends TripDetilsState{
//   String massege;
//   FavoriteErorrState({required this.massege});
//   @override
//   // TODO: implement props
//   List<Object?> get props => [massege];
// }