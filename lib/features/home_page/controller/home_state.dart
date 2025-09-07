part of 'home_bloc.dart';

@immutable
sealed class HomeState extends Equatable{}

final class HomeInitial extends HomeState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetTopRatedLoadingState extends HomeState{
  @override

  List<Object?> get props => [];

}
class GetTopRatedSuccessState extends HomeState{
  @override

  List<Object?> get props => [];

}
class GetTopRatedErorrState extends HomeState{
  final String Erorr;
  GetTopRatedErorrState(this.Erorr);
  @override

  List<Object?> get props => [];

}
class GetAllGovernorateSuccessState extends HomeState{
  List<GovernorateModel> governorates;
  GetAllGovernorateSuccessState({required this.governorates});
  @override
  // TODO: implement props
  List<Object?> get props => [governorates];
}
class GetAllGovernorateLoadingState extends HomeState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetAllGovernorateErorrState extends HomeState{
  String massege;
  GetAllGovernorateErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}
class GetLatestSiteSuccessState extends HomeState{
  List<SiteModel> latestSites;
  GetLatestSiteSuccessState({required this.latestSites});
  @override
  // TODO: implement props
  List<Object?> get props => [latestSites];
}
class GetLatestSiteLoadingState extends HomeState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetLatestSiteErorrState extends HomeState{
  String massege;
  GetLatestSiteErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}
class GetLatestSiteWithOffersSuccessState extends HomeState{
  List<HomeGroupTrip> latestSitesWithDiscount;
  GetLatestSiteWithOffersSuccessState({required this.latestSitesWithDiscount});
  @override
  // TODO: implement props
  List<Object?> get props => [latestSitesWithDiscount];
}
class GetLatestSiteWithOffersLoadingState extends HomeState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetLatestSiteWithOffersErorrState extends HomeState{
  String massege;
  GetLatestSiteWithOffersErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}
class FavoriteSuccessState extends HomeState{
  FavoriteSuccessState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class FavoriteLoadingState extends HomeState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class FavoriteErorrState extends HomeState{
  String massege;
  FavoriteErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}

class GetGroupTripSuccessState extends HomeState{
  List<HomeGroupTrip> groupTrips;
  GetGroupTripSuccessState({required this.groupTrips});
  @override
  // TODO: implement props
  List<Object?> get props => [groupTrips];
}
class GetGroupTripLoadingState extends HomeState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetGroupTripErorrState extends HomeState{
  String massege;
  GetGroupTripErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}