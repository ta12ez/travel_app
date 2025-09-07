// import 'dart:convert';
// import 'package:bloc/bloc.dart';
// import 'package:dio/dio.dart';
// import 'package:equatable/equatable.dart';
// import 'package:meta/meta.dart';
// import 'package:travel_app/core/network/api_constance.dart';
// import 'package:travel_app/core/network/dio_helper.dart';
// import 'package:travel_app/core/network/header_constant.dart';
// import 'package:travel_app/features/country_detiles/model/contry_ditailes_model.dart';
//
//
// part 'show_more_trip_event.dart';
// part 'show_more_trip_state.dart';
//
// class ShowMoreTripBloc extends Bloc<ShowMoreTripEvent, ShowMoreTripState> {
//   List<SiteModel> _allSites = [];
//   List<String> _allActivities = [];
//   List<double> _allRatings = [];
//
//   String? _activityFilter;
//   double? _minPrice, _maxPrice;
//   double? _minRating;
//
//   ShowMoreTripBloc() : super(TripInitial()) {
//     on<FetchGovernorateSitesEvent>(_onFetch);
//     on<FilterTripsByActivityEvent>(_onFilterActivity);
//     on<FilterTripsByRangePriceEvent>(_onFilterPriceRange);
//     on<FilterTripsByRatingEvent>(_onFilterRating);
//   }
//
//   // getters to expose activities and ratings for filters UI
//   List<String> get allActivities => _allActivities;
//   List<double> get allRatings => _allRatings;
//
//   Future<void> _onFetch(FetchGovernorateSitesEvent e, Emitter<ShowMoreTripState> emit) async {
//     emit(TripLoading());
//     try {
//       final response = await DioHelper.getData(url: ApiConstance.getHomeGovernorates,token: HeaderConstant.token);
//
//       if (response.statusCode == 200) {
//         final data = response.data['data']['original'];
//         final List sitesJson = data['sites'] ?? [];
//         final List<SiteModel> sites = sitesJson.map((e) => SiteModel.fromJson(e)).toList();
//
//         final allActivities = <String>{};
//         final allRatings = <double>{};
//         for (var site in sites) {
//           allActivities.addAll(site.activities.map((a) => a.name));
//           allRatings.add(site.averageRating);
//         }
//
//         _allSites = sites;
//         _allActivities = allActivities.toList();
//         _allRatings = allRatings.toList()..sort((a, b) => b.compareTo(a)); // ترتيب تنازلي
//
//         _activityFilter = null;
//         _minPrice = _maxPrice = null;
//         _minRating = null;
//
//         emit(TripLoaded(sites: _applyFilters()));
//       } else {
//         emit(TripError('فشل في جلب البيانات'));
//       }
//     } catch (e) {
//       emit(TripError(e.toString()));
//     }
//   }
//
//   void _onFilterActivity(FilterTripsByActivityEvent e, Emitter<ShowMoreTripState> emit) {
//     _activityFilter = (_activityFilter == e.activity) ? null : e.activity;
//     emit(TripLoaded(
//       sites: _applyFilters(),
//       activityFilter: _activityFilter,
//       minPrice: _minPrice,
//       maxPrice: _maxPrice,
//       minRating: _minRating,
//     ));
//   }
//
//   void _onFilterPriceRange(FilterTripsByRangePriceEvent e, Emitter<ShowMoreTripState> emit) {
//     final same = (_minPrice == e.minPrice && _maxPrice == e.maxPrice);
//     if (same) {
//       _minPrice = _maxPrice = null;
//     } else {
//       _minPrice = e.minPrice;
//       _maxPrice = e.maxPrice;
//     }
//     emit(TripLoaded(
//       sites: _applyFilters(),
//       activityFilter: _activityFilter,
//       minPrice: _minPrice,
//       maxPrice: _maxPrice,
//       minRating: _minRating,
//     ));
//   }
//
//   void _onFilterRating(FilterTripsByRatingEvent e, Emitter<ShowMoreTripState> emit) {
//     _minRating = (_minRating == e.minRating) ? null : e.minRating;
//     emit(TripLoaded(
//       sites: _applyFilters(),
//       activityFilter: _activityFilter,
//       minPrice: _minPrice,
//       maxPrice: _maxPrice,
//       minRating: _minRating,
//     ));
//   }
//
//   List<SiteModel> _applyFilters() {
//     return _allSites.where((site) {
//       if (_activityFilter != null && !site.activities.any((a) => a.name == _activityFilter)) return false;
//       if (_minPrice != null && _maxPrice != null) {
//         if (site.finalPrice < _minPrice! || site.finalPrice > _maxPrice!) return false;
//       }
//       if (_minRating != null && site.averageRating < _minRating!) return false;
//       return true;
//     }).toList();
//   }
// }
//
