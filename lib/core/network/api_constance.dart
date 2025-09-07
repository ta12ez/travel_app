class ApiConstance {
  static const String basUrl = "https://a9a58d77c282.ngrok-free.app/api/";

  static const String login = "${basUrl}login";
  static const String register = "${basUrl}register";
  static const String getChallenges = "${basUrl}getCompetition";
  static const String getHomeGovernorates = "${basUrl}showAllGovernorates";
  static const String getLatestSite = "${basUrl}latest";
  static const String getLatestGroup = "${basUrl}latestGroup";
  static const String getLatestSiteWithOffers =
      "${basUrl}getLatestGroupTripsWithDiscount";
  static String getSiteDetailes(id) => "${basUrl}getDetailedTouristSite/${id}";
  static String getGovernorateDetailes(id) =>
      "${basUrl}getSitesByGovernorate/${id}";
  static const String rateTrip = "${basUrl}rateSite";
  static const String rateGroupTrip = "${basUrl}rateGroupTrip";
  static String getGroupTripDetailes(id) => "${basUrl}getTripById/${id}";
  static const String favoriteSite = "${basUrl}toggle";
  static const String getGroupTrip = "${basUrl}getAllTripGroupTrips";
  static const String searchGroupTrip = "${basUrl}autocomplete";
  static const String searchTrip = "${basUrl}autocompleteTouristSite";
  static const String getFavorite = "${basUrl}list";
  static const String getReservation = "${basUrl}getUserReservationStatus";
  static String cancelReservation(id) => "${basUrl}cancelByUser/${id}";
  static const String validatePayment = "${basUrl}payment-success";
  static String getReservationId(id) => "${basUrl}getReservationById/${id}";
  static String createPayment(id) => "${basUrl}createStripeSession/${id}";
  static const String applyDiscount = "${basUrl}applyDiscount";
  static const String applyDiscountCode = "${basUrl}applyDiscountbyCode";
  static const String getPaidReservation = "${basUrl}userPaidReservations";
  static const String addReservation = "${basUrl}reservations";
  static const String getProfile = "${basUrl}profile";
  static const String getPoint = "${basUrl}showUserPoints";
  static const String updateProfile = "${basUrl}updateProfile";
  static const String replaceProfilePhoto = "${basUrl}replaceProfilePhoto";
  static const String deleteProfilePhoto = "${basUrl}deleteProfilePhoto";
  static const String sendCode = "${basUrl}sendCode";
  static const String verifyCode = "${basUrl}verifyCode";
  static const String resetPassword = "${basUrl}reset";
  static const String logout = "${basUrl}logout";
  static const String addSuggestion = "${basUrl}addSuggestion";
  static const String storefcm = "${basUrl}storefcm";
  static const String markAsRead = "${basUrl}markAsRead";
  static const String index = "${basUrl}index";
}
