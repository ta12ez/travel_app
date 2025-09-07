import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appNamer': 'My Trips',
      'login': 'LogIn',
      'home': 'Home',
      'favorite': 'Favorite',
      'challenges': 'Challenges',
      'group_trip': 'Group Trip',
      'cities': 'Cities',
      'newly_add': 'Newly Add',
      'offers': 'Offers',
      'join_now': 'Join Now',
      'search':'Search',
      'search_for_your_trip':'Search For Your Trip',
      'reservation':'Reservation',
      'cancel_reservation':'Cancel Reservation',
      'create_account':'Create Account',
      'name':' Name',
      'last_name':'Last Name',
      'phone_number':'Phone Number',
      'national_id':'National Id',
      'email':'Email',
      'old_pass_word':'Old PassWord',
      'password':'PassWord',
      're_password':'RePassWord',
      'register':'Register',
      'have_account':'Have Account? ',
      'profile':'Profile',
      'edite':'Edite',
      'point':'Points',
      'notification':'Notification',
      'log_out':'LogOut',
      'do_not_have_account':'Don\'t Have Account? ',
      'registration_period':'Registration Period',
      'number_of_people_allowed':'Number Of People Allowed',
      'start_registration':'Start Registration',
      'end_registration':'End Registration',

      'begins':'Begins',
      'return':'Return',
      'available_attachments':'Available Attachments',
      'tourist_areas':'Tourist Areas',
      'all':'All',
      'price':'Price',
      'activity':'Activity',
      'attachment':'Attachment',

      'rate':'Rate',
      'language':'Language',
      'arabic':'Arabic',
      'english':'English',
      'choose_language':'Choose Language',
      'change_mode':'Change Mode',
      'dark_mode':'Dark Mode',
      'light_mode':'Light Mode',
      'choose_mode':'Choose Mode',
  'skip':'Skip',
      'next':'Next',
      'do_you_want_to_skip':'do you want to skip?',
      'your_safety':'Your Safety is Your Responsibility',

      "required_field": "This field is required",
      "invalid_email": "Invalid email address",
      "invalid_phone": "Invalid phone number. Must be 9 to 15 digits",
      "invalid_national_id": "Invalid national ID",
      "password_length_error": "Password must be at least 8 characters",
      "passwords_do_not_match": "Passwords do not match",
      "address":"Address",
      "choose_city": "Choose City",
      "select_city": "Select City",
      "id_back":"back face Id",
      "id_front":"front face Id",
      "paid_reservation":"Paid Reservation",
      "id":"Id",
      "pending":"Pending",
      "cancelled":"Cancelled",
      "approved":"Approved",
      "paid":"Paid",
      "forget_your_password":"Forget Your PassWord",
      "sent_cod":"Sent Code",
      "enter_your_email_to_reset":"Enter Your Email to Reset",
      "enter_the_code":"Enter The Code",
      "check":"check",
      "resend_after":"Resend After:",
      "resend":"Resend",
      "invalid_code":"Invalid Code",
      "do_you_want_to_re_enter_email":"Do You Want To Re_Enter Email",
      "re_enter_email":"Re_enter Email",
      "wait":"Wait",
      "reset":"Reset",
      "reset_your_password":"Reset Your Password",

      "about_us": "About Us",
      "company_name": "Nature Friends",
      "description":
      "Licensed by the Ministry of Tourism, specialized in nature trips, eco-tourism, and travel programs.",
      "location": "Headquarters: Lattakia",
      "phone": "Phone",
      "email": "Email",
      "facebook": "Facebook Page",
      "creation_date": "Established: 2-Jan-2021",
      "please_log_in":"Please log in",
      "rate_the_trip":"Rate the trip",
      "your_suggestions":"Your suggestions",
      "send":"Send",
      "rate_the_site":"Rate the site",
      "mark_as_read":"Mark as read",
      "welcomeText":"Welcome to Rehla....where the adventure begins",
      "onBording1":"Get ready to discover new places and enjoy every moment with a trip.",
      "onBording2":"Your trip is easier with the Rehla app. Book and enjoy.",
          "welcome":"Welcome to Rehla",
  "welcome2":"where the adventure begins",
      "coast":"Coast",
      "number_of_people":"Number of people"

    },
    'ar': {
      'appNamer': 'رحلاتي',
      'login': 'تسجيل الدخول',
      'home': 'الرئيسية',
      'favorite': 'المفضلة',
      'challenges': 'التحديات',
      'group_trip': 'رحلات جماعية',
      'cities': 'المحافظات',
      'newly_add': 'المضاف حديثا',
      'offers': 'العروض',
      'join_now': 'انضم الآن',
      'search':'البحث',
      'search_for_your_trip':'ابحث عن رحلتك',
      'reservation':'الحجوزات',
      'cancel_reservation':'الغاء الحجز',
      'create_account':'انشاء حساب',
      'name':'الاسم',
      'last_name':'الكنية',
      'phone_number':'رقم الهاتف',
      'national_id':'الرقم الوطني',
      'email':'البريد الالكتروني',
      'old_pass_word':'كلمة السر السابقة',
      'password':'كلمة السر',
      're_password':'أعد كلمة السر',
      'register':'تسجيل الدخول',
      'have_account':'لديك حساب؟ ',
      'profile':'الملف الشخصي',
      'edite':'تعديل معلوماتك',
      'point':'النقاط',
      'notification':'الاشعارات',
      'log_out':'تسجيل الخروج',
      'do_not_have_account':'ليس لديك حساب؟ ',
      'registration_period':'فترة التسجيل',
      'start_registration':'بدأ التسجيل',
      'end_registration':'نهاية التسجيل',

      'number_of_people_allowed':'عدد الأشخاص المسموح',

      'begins':'الانطلاق',
      'return':'العودة',
      'available_attachments':'المرفقات المتاحة',
      'tourist_areas':'المناطق السياحية',
      'all':'الكل',
      'price':'حسب السعر',
      'activity':'حسب النشاط',
      'attachment':'حسب المرفق',

      'rate':'حسب التقييم',
      'language':'اللغة',
      'arabic':'العربية',
      'english':'الانكليزية',
      'choose_language':'اختر لغة',
      'change_mode':'تغيير الوضع',
      'dark_mode':'الوضع الليلي',
      'light_mode':'الوضع النهاري',
      'choose_mode':'اختر وضع',
      'skip':'تخطي',
      'next':'التالي',
      'do_you_want_to_skip':'هل ترغب بالتخطي؟',
      'your_safety':'أمانك مسؤوليتك',

      "required_field": "هذا الحقل مطلوب",
      "invalid_email": "البريد الإلكتروني غير صالح",
      "invalid_phone": "رقم الهاتف غير صالح، يجب أن يحتوي على 9 إلى 15 رقمًا",
      "invalid_national_id": "الرقم الوطني غير صالح",
      "password_length_error": "كلمة المرور يجب أن تكون 8 أحرف على الأقل",
      "passwords_do_not_match": "كلمتا المرور غير متطابقتين",
        "address":"الموقع",
        "choose_city": "اختر المحافظة",
        "select_city": "اختر من القائمة",
      "id_back":"الوجه الخلفي للهوية",
      "id_front":"الوجه الامامي للهوية",
      "paid_reservation":"الحجوزات المدفوعة",
      "id":"الهوية",
      "pending":"الانتظار",
      "cancelled":"الملغي",
      "approved":"المقبول",
      "paid":"دفع",
      "forget_your_password":"نسيت كلمة السر",
      "enter_your_email_to_reset":"ادخل ايميلك لاعادة تعيينها",
      "sent_cod":"ارسل الكود",
      "enter_the_code":"ادخل الكود",
      "check":"تحقق",
      "resend_after":"اعد الارسال بعد:",
      "resend":"اعد الارسال",
      "invalid_code":"رمز غير صحيح",
      "do_you_want_to_re_enter_email":"هل تريد إعادة إدخال البريد الإلكتروني أو الانتظار؟",
      "re_enter_email":"إعادة إدخال البريد",
      "wait":"الانتظار",
      "reset":"اعد تعينها",
      "reset_your_password":"اعد تعيين كلمة السر",
      "our_facebook_page":"صفحتنا على فيسبوك",

      "about_us": "من نحن",
      "company_name": "أصدقاء الطبيعة",
      "description":
      "مرخصة من وزارة السياحة، متخصصة برحلات بالطبيعة والسياحة البيئية وبرامج ورحلات سياحية.",
      "location": "مقرنا الرئيسي في: اللاذقية",
      "phone": "رقم التواصل",
      "our_email": "البريد الإلكتروني",
      "facebook": "صفحتنا على فيسبوك",
      "creation_date": "تاريخ الإنشاء: 2-يناير-2021",
      "please_log_in":"الرجاء تسجيل الدخول",
      "rate_the_trip":"قيّم الرحلة",
          "your_suggestions":"اقتراحاتك",
      "send":"ارسل",
      "rate_the_site":"قيم الموقع",
      "mark_as_read":"تمييز كمقروءة",
      "welcomeText":"أهلا بك في رحلة ....حيث تبدأ المغامرة",
      "onBording1":"استعد لاكتشاف أماكن جديدة والاستمتاع بكل لحظة مع رحلة",
      "onBording2":"رحلتك أسهل مع تطبيق Rehla .. احجز واستمتع",
          "welcome":"أهلا بك في رحلة",
           "welcome2":"حيث تبدأ المغامرة",
      "coast":"التكلفة",
      "number_of_people":"عدد الاشخاص"


    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
