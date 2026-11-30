import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'SHANZA'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In ar, this message translates to:
  /// **'SHOP EVERYTHING, ANYWHERE'**
  String get appTagline;

  /// No description provided for @ok.
  ///
  /// In ar, this message translates to:
  /// **'حسناً'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @yes.
  ///
  /// In ar, this message translates to:
  /// **'نعم'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In ar, this message translates to:
  /// **'لا'**
  String get no;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @skip.
  ///
  /// In ar, this message translates to:
  /// **'تخطي'**
  String get skip;

  /// No description provided for @done.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get done;

  /// No description provided for @submit.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get submit;

  /// No description provided for @continueText.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get continueText;

  /// No description provided for @viewAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get viewAll;

  /// No description provided for @change.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get change;

  /// No description provided for @apply.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق'**
  String get apply;

  /// No description provided for @search.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get search;

  /// No description provided for @loading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحميل...'**
  String get loading;

  /// No description provided for @and.
  ///
  /// In ar, this message translates to:
  /// **' و'**
  String get and;

  /// No description provided for @navHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// No description provided for @navStore.
  ///
  /// In ar, this message translates to:
  /// **'المتجر'**
  String get navStore;

  /// No description provided for @navCategories.
  ///
  /// In ar, this message translates to:
  /// **'التصنيفات'**
  String get navCategories;

  /// No description provided for @navWishlist.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get navWishlist;

  /// No description provided for @navOrders.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get navOrders;

  /// No description provided for @navProfile.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get navProfile;

  /// No description provided for @deliverTo.
  ///
  /// In ar, this message translates to:
  /// **'التوصيل إلى'**
  String get deliverTo;

  /// No description provided for @flashSale.
  ///
  /// In ar, this message translates to:
  /// **'عروض حصرية'**
  String get flashSale;

  /// No description provided for @flashSaleEndsIn.
  ///
  /// In ar, this message translates to:
  /// **'ينتهي العرض خلال'**
  String get flashSaleEndsIn;

  /// No description provided for @recommendedForYou.
  ///
  /// In ar, this message translates to:
  /// **'موصى به لك'**
  String get recommendedForYou;

  /// No description provided for @newArrivals.
  ///
  /// In ar, this message translates to:
  /// **'وصل حديثاً'**
  String get newArrivals;

  /// No description provided for @popularBrands.
  ///
  /// In ar, this message translates to:
  /// **'أشهر الماركات'**
  String get popularBrands;

  /// No description provided for @reorder.
  ///
  /// In ar, this message translates to:
  /// **'إعادة الطلب'**
  String get reorder;

  /// No description provided for @orderStatusUnderReview.
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة'**
  String get orderStatusUnderReview;

  /// No description provided for @orderStatusConfirmed.
  ///
  /// In ar, this message translates to:
  /// **'تم التأكيد'**
  String get orderStatusConfirmed;

  /// No description provided for @orderStatusProcessing.
  ///
  /// In ar, this message translates to:
  /// **'قيد التجهيز'**
  String get orderStatusProcessing;

  /// No description provided for @orderStatusOutForDelivery.
  ///
  /// In ar, this message translates to:
  /// **'خرج للتوصيل'**
  String get orderStatusOutForDelivery;

  /// No description provided for @orderStatusDelivered.
  ///
  /// In ar, this message translates to:
  /// **'تم التسليم'**
  String get orderStatusDelivered;

  /// No description provided for @orderStatusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغي'**
  String get orderStatusCancelled;

  /// No description provided for @onBoardingTitle1.
  ///
  /// In ar, this message translates to:
  /// **'اختر منتجك المفضل'**
  String get onBoardingTitle1;

  /// No description provided for @onBoardingTitle2.
  ///
  /// In ar, this message translates to:
  /// **'اختر طريقة الدفع'**
  String get onBoardingTitle2;

  /// No description provided for @onBoardingTitle3.
  ///
  /// In ar, this message translates to:
  /// **'التوصيل حتى باب منزلك'**
  String get onBoardingTitle3;

  /// No description provided for @onBoardingSubTitle1.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك في عالم من الخيارات المتنوعة — منتجك المثالي بانتظارك!'**
  String get onBoardingSubTitle1;

  /// No description provided for @onBoardingSubTitle2.
  ///
  /// In ar, this message translates to:
  /// **'لتجربة تسوق مريحة، اختر وسيلة الدفع التي تناسبك بكل سهولة وأمان!'**
  String get onBoardingSubTitle2;

  /// No description provided for @onBoardingSubTitle3.
  ///
  /// In ar, this message translates to:
  /// **'من متجرنا إلى باب منزلك — توصيل سريع وآمن حتى عتبة دارك!'**
  String get onBoardingSubTitle3;

  /// No description provided for @loginTitle.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بعودتك،'**
  String get loginTitle;

  /// No description provided for @loginSubTitle.
  ///
  /// In ar, this message translates to:
  /// **'اكتشف خيارات لا حصر لها وتجربة تسوق استثنائية.'**
  String get loginSubTitle;

  /// No description provided for @signUpTitle.
  ///
  /// In ar, this message translates to:
  /// **'لننشئ حسابك الجديد'**
  String get signUpTitle;

  /// No description provided for @forgetPasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور'**
  String get forgetPasswordTitle;

  /// No description provided for @forgetPasswordSubTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا تقلق، أدخل بريدك الإلكتروني وسنرسل لك رابطاً لإعادة تعيين كلمة المرور.'**
  String get forgetPasswordSubTitle;

  /// No description provided for @changeYourPasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال رابط إعادة تعيين كلمة المرور'**
  String get changeYourPasswordTitle;

  /// No description provided for @changeYourPasswordSubTitle.
  ///
  /// In ar, this message translates to:
  /// **'أمان حسابك أولويتنا! أرسلنا إليك رابطاً آمناً لتغيير كلمة المرور وحماية حسابك.'**
  String get changeYourPasswordSubTitle;

  /// No description provided for @confirmEmailTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من بريدك الإلكتروني!'**
  String get confirmEmailTitle;

  /// No description provided for @confirmEmailSubTitle.
  ///
  /// In ar, this message translates to:
  /// **'تهانينا! حسابك جاهز تقريباً: أكّد بريدك الإلكتروني لتبدأ التسوق والاستمتاع بأفضل العروض.'**
  String get confirmEmailSubTitle;

  /// No description provided for @yourAccountCreatedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء حسابك بنجاح!'**
  String get yourAccountCreatedTitle;

  /// No description provided for @yourAccountCreatedSubTitle.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك في وجهتك المثالية للتسوق: تم تفعيل حسابك، استمتع بتجربة تسوق سلسة وممتعة!'**
  String get yourAccountCreatedSubTitle;

  /// No description provided for @firstName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الأول'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In ar, this message translates to:
  /// **'اسم العائلة'**
  String get lastName;

  /// No description provided for @fullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get fullName;

  /// No description provided for @email.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get email;

  /// No description provided for @password.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get confirmPassword;

  /// No description provided for @newPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get newPassword;

  /// No description provided for @username.
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم'**
  String get username;

  /// No description provided for @phoneNo.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال'**
  String get phoneNo;

  /// No description provided for @address.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get address;

  /// No description provided for @rememberMe.
  ///
  /// In ar, this message translates to:
  /// **'تذكرني'**
  String get rememberMe;

  /// No description provided for @forgetPassword.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgetPassword;

  /// No description provided for @signIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get createAccount;

  /// No description provided for @continueAsGuest.
  ///
  /// In ar, this message translates to:
  /// **'الدخول كضيف'**
  String get continueAsGuest;

  /// No description provided for @logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logout;

  /// No description provided for @orSignInWith.
  ///
  /// In ar, this message translates to:
  /// **'أو سجّل الدخول عبر'**
  String get orSignInWith;

  /// No description provided for @orSignUpWith.
  ///
  /// In ar, this message translates to:
  /// **'أو أنشئ حساباً عبر'**
  String get orSignUpWith;

  /// No description provided for @iAgreeTo.
  ///
  /// In ar, this message translates to:
  /// **'أوافق على '**
  String get iAgreeTo;

  /// No description provided for @privacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get privacyPolicy;

  /// No description provided for @termsOfUse.
  ///
  /// In ar, this message translates to:
  /// **'شروط الاستخدام'**
  String get termsOfUse;

  /// No description provided for @resendEmail.
  ///
  /// In ar, this message translates to:
  /// **'إعادة إرسال البريد'**
  String get resendEmail;

  /// No description provided for @mustAgreeToTerms.
  ///
  /// In ar, this message translates to:
  /// **'يرجى الموافقة على سياسة الخصوصية وشروط الاستخدام'**
  String get mustAgreeToTerms;

  /// No description provided for @guestUser.
  ///
  /// In ar, this message translates to:
  /// **'زائر'**
  String get guestUser;

  /// No description provided for @guestModeWelcome.
  ///
  /// In ar, this message translates to:
  /// **'تم الدخول كضيف'**
  String get guestModeWelcome;

  /// No description provided for @welcomeBack.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بعودتك'**
  String get welcomeBack;

  /// No description provided for @guestAccountSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لإدارة حسابك'**
  String get guestAccountSubtitle;

  /// No description provided for @guestActionRequiredTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول مطلوب'**
  String get guestActionRequiredTitle;

  /// No description provided for @guestCartPrompt.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لإضافة المنتجات إلى السلة وإتمام الطلبات.'**
  String get guestCartPrompt;

  /// No description provided for @guestWishlistPrompt.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لحفظ المنتجات في قائمة المفضلة.'**
  String get guestWishlistPrompt;

  /// No description provided for @guestOrdersPrompt.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لمتابعة طلباتك السابقة والحالية.'**
  String get guestOrdersPrompt;

  /// No description provided for @guestAddressesPrompt.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لإدارة عناوين التوصيل الخاصة بك.'**
  String get guestAddressesPrompt;

  /// No description provided for @guestProfilePrompt.
  ///
  /// In ar, this message translates to:
  /// **'أنت تتصفح التطبيق كضيف حالياً. سجّل الدخول للوصول إلى ملفك الشخصي.'**
  String get guestProfilePrompt;

  /// No description provided for @confirmEmailSentMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال رابط التأكيد إلى {email}'**
  String confirmEmailSentMessage(String email);

  /// No description provided for @pleaseConfirmEmailMessage.
  ///
  /// In ar, this message translates to:
  /// **'يرجى تأكيد بريدك الإلكتروني: {email}'**
  String pleaseConfirmEmailMessage(String email);

  /// No description provided for @passwordResetEmailSentMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال رابط إعادة تعيين كلمة المرور إلى {email}'**
  String passwordResetEmailSentMessage(String email);

  /// No description provided for @socialSignInUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول عبر {provider} غير متاح حالياً أو تم إلغاؤه'**
  String socialSignInUnavailable(String provider);

  /// No description provided for @emailRequired.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني مطلوب.'**
  String get emailRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال بريد إلكتروني صحيح.'**
  String get invalidEmail;

  /// No description provided for @passwordRequired.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور مطلوبة.'**
  String get passwordRequired;

  /// No description provided for @passwordMinLength.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تكون كلمة المرور 6 أحرف على الأقل.'**
  String get passwordMinLength;

  /// No description provided for @passwordUppercase.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل.'**
  String get passwordUppercase;

  /// No description provided for @passwordNumber.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تحتوي كلمة المرور على رقم واحد على الأقل.'**
  String get passwordNumber;

  /// No description provided for @passwordSpecialChar.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تحتوي كلمة المرور على رمز خاص واحد على الأقل.'**
  String get passwordSpecialChar;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين.'**
  String get passwordsDoNotMatch;

  /// No description provided for @phoneRequired.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال مطلوب.'**
  String get phoneRequired;

  /// No description provided for @invalidPhone.
  ///
  /// In ar, this message translates to:
  /// **'صيغة رقم الجوال غير صحيحة (أدخل 9 إلى 15 رقماً).'**
  String get invalidPhone;

  /// No description provided for @firstNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الأول مطلوب.'**
  String get firstNameRequired;

  /// No description provided for @lastNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'اسم العائلة مطلوب.'**
  String get lastNameRequired;

  /// No description provided for @addressRequired.
  ///
  /// In ar, this message translates to:
  /// **'العنوان مطلوب.'**
  String get addressRequired;

  /// No description provided for @fieldRequired.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب.'**
  String get fieldRequired;

  /// No description provided for @homeAppbarTitle.
  ///
  /// In ar, this message translates to:
  /// **'يوم رائع للتسوق'**
  String get homeAppbarTitle;

  /// No description provided for @searchInStore.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في المتجر...'**
  String get searchInStore;

  /// No description provided for @popularCategories.
  ///
  /// In ar, this message translates to:
  /// **'التصنيفات الشائعة'**
  String get popularCategories;

  /// No description provided for @topRatedProducts.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات الأعلى تقييماً'**
  String get topRatedProducts;

  /// No description provided for @featuredProducts.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات المميزة'**
  String get featuredProducts;

  /// No description provided for @noProductsFound.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد منتجات متاحة حالياً'**
  String get noProductsFound;

  /// No description provided for @searchProductsHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن منتج بالاسم أو الوصف...'**
  String get searchProductsHint;

  /// No description provided for @noSearchResults.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم العثور على منتجات مطابقة لبحثك'**
  String get noSearchResults;

  /// No description provided for @storeTitle.
  ///
  /// In ar, this message translates to:
  /// **'المتجر'**
  String get storeTitle;

  /// No description provided for @allProducts.
  ///
  /// In ar, this message translates to:
  /// **'جميع المنتجات'**
  String get allProducts;

  /// No description provided for @allBrands.
  ///
  /// In ar, this message translates to:
  /// **'جميع العلامات التجارية'**
  String get allBrands;

  /// No description provided for @featuredBrands.
  ///
  /// In ar, this message translates to:
  /// **'العلامات التجارية المميزة'**
  String get featuredBrands;

  /// No description provided for @featured.
  ///
  /// In ar, this message translates to:
  /// **'علامة تجارية مميزة'**
  String get featured;

  /// No description provided for @youMightLike.
  ///
  /// In ar, this message translates to:
  /// **'قد يعجبك أيضاً'**
  String get youMightLike;

  /// No description provided for @productsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} منتج'**
  String productsCount(int count);

  /// No description provided for @noCategoriesFound.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تصنيفات متاحة'**
  String get noCategoriesFound;

  /// No description provided for @noBrandsFound.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد علامات تجارية متاحة'**
  String get noBrandsFound;

  /// No description provided for @sortBy.
  ///
  /// In ar, this message translates to:
  /// **'الترتيب حسب'**
  String get sortBy;

  /// No description provided for @sortHighestRated.
  ///
  /// In ar, this message translates to:
  /// **'الأعلى تقييماً'**
  String get sortHighestRated;

  /// No description provided for @sortPriceLowToHigh.
  ///
  /// In ar, this message translates to:
  /// **'السعر: من الأقل إلى الأعلى'**
  String get sortPriceLowToHigh;

  /// No description provided for @sortPriceHighToLow.
  ///
  /// In ar, this message translates to:
  /// **'السعر: من الأعلى إلى الأقل'**
  String get sortPriceHighToLow;

  /// No description provided for @sortNewest.
  ///
  /// In ar, this message translates to:
  /// **'الأحدث'**
  String get sortNewest;

  /// No description provided for @sortName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get sortName;

  /// No description provided for @productDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل المنتج'**
  String get productDetails;

  /// No description provided for @variation.
  ///
  /// In ar, this message translates to:
  /// **'المواصفات'**
  String get variation;

  /// No description provided for @priceLabel.
  ///
  /// In ar, this message translates to:
  /// **'السعر:'**
  String get priceLabel;

  /// No description provided for @stockLabel.
  ///
  /// In ar, this message translates to:
  /// **'التوفر:'**
  String get stockLabel;

  /// No description provided for @statusLabel.
  ///
  /// In ar, this message translates to:
  /// **'الحالة:'**
  String get statusLabel;

  /// No description provided for @inStock.
  ///
  /// In ar, this message translates to:
  /// **'متوفر'**
  String get inStock;

  /// No description provided for @lowStock.
  ///
  /// In ar, this message translates to:
  /// **'كمية محدودة'**
  String get lowStock;

  /// No description provided for @outOfStock.
  ///
  /// In ar, this message translates to:
  /// **'غير متوفر'**
  String get outOfStock;

  /// No description provided for @colors.
  ///
  /// In ar, this message translates to:
  /// **'الألوان'**
  String get colors;

  /// No description provided for @sizes.
  ///
  /// In ar, this message translates to:
  /// **'المقاسات'**
  String get sizes;

  /// No description provided for @description.
  ///
  /// In ar, this message translates to:
  /// **'الوصف'**
  String get description;

  /// No description provided for @reviewsWithCount.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات ({count})'**
  String reviewsWithCount(int count);

  /// No description provided for @addToCart.
  ///
  /// In ar, this message translates to:
  /// **'أضف إلى السلة'**
  String get addToCart;

  /// No description provided for @addedToCart.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة المنتج إلى السلة'**
  String get addedToCart;

  /// No description provided for @addedToWishlist.
  ///
  /// In ar, this message translates to:
  /// **'تمت الإضافة إلى المفضلة'**
  String get addedToWishlist;

  /// No description provided for @removedFromWishlist.
  ///
  /// In ar, this message translates to:
  /// **'تمت الإزالة من المفضلة'**
  String get removedFromWishlist;

  /// No description provided for @checkoutNow.
  ///
  /// In ar, this message translates to:
  /// **'اشترِ الآن'**
  String get checkoutNow;

  /// No description provided for @showMore.
  ///
  /// In ar, this message translates to:
  /// **'عرض المزيد'**
  String get showMore;

  /// No description provided for @showLess.
  ///
  /// In ar, this message translates to:
  /// **'عرض أقل'**
  String get showLess;

  /// No description provided for @shareProductMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ تفاصيل المنتج للمشاركة'**
  String get shareProductMessage;

  /// No description provided for @noDescriptionAvailable.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد وصف إضافي لهذا المنتج.'**
  String get noDescriptionAvailable;

  /// No description provided for @reviewsAndRatings.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات والمراجعات'**
  String get reviewsAndRatings;

  /// No description provided for @reviewsVerifiedNote.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات والمراجعات موثقة من عملاء قاموا بشراء هذا المنتج.'**
  String get reviewsVerifiedNote;

  /// No description provided for @ratingsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} تقييم'**
  String ratingsCount(String count);

  /// No description provided for @noReviewsYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تقييمات لهذا المنتج بعد'**
  String get noReviewsYet;

  /// No description provided for @addReview.
  ///
  /// In ar, this message translates to:
  /// **'أضف تقييمك'**
  String get addReview;

  /// No description provided for @reviewTitleHint.
  ///
  /// In ar, this message translates to:
  /// **'عنوان التقييم (اختياري)'**
  String get reviewTitleHint;

  /// No description provided for @reviewCommentHint.
  ///
  /// In ar, this message translates to:
  /// **'شارك تجربتك مع المنتج...'**
  String get reviewCommentHint;

  /// No description provided for @reviewSubmitted.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال تقييمك بنجاح'**
  String get reviewSubmitted;

  /// No description provided for @verifiedPurchase.
  ///
  /// In ar, this message translates to:
  /// **'شراء موثق'**
  String get verifiedPurchase;

  /// No description provided for @storeReply.
  ///
  /// In ar, this message translates to:
  /// **'رد المتجر'**
  String get storeReply;

  /// No description provided for @wishlistTitle.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get wishlistTitle;

  /// No description provided for @wishlistEmpty.
  ///
  /// In ar, this message translates to:
  /// **'قائمة المفضلة فارغة'**
  String get wishlistEmpty;

  /// No description provided for @wishlistEmptySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أضف المنتجات التي تعجبك للرجوع إليها بسهولة لاحقاً.'**
  String get wishlistEmptySubtitle;

  /// No description provided for @browseStore.
  ///
  /// In ar, this message translates to:
  /// **'تصفح المتجر'**
  String get browseStore;

  /// No description provided for @cartTitle.
  ///
  /// In ar, this message translates to:
  /// **'سلة التسوق'**
  String get cartTitle;

  /// No description provided for @cartEmpty.
  ///
  /// In ar, this message translates to:
  /// **'سلة التسوق فارغة'**
  String get cartEmpty;

  /// No description provided for @cartEmptySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يبدو أنك لم تضف أي منتجات إلى سلتك بعد.'**
  String get cartEmptySubtitle;

  /// No description provided for @checkout.
  ///
  /// In ar, this message translates to:
  /// **'إتمام الشراء'**
  String get checkout;

  /// No description provided for @checkoutWithAmount.
  ///
  /// In ar, this message translates to:
  /// **'إتمام الشراء ({amount})'**
  String checkoutWithAmount(String amount);

  /// No description provided for @orderReview.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة الطلب'**
  String get orderReview;

  /// No description provided for @promoCodeHint.
  ///
  /// In ar, this message translates to:
  /// **'هل لديك رمز خصم؟ أدخله هنا'**
  String get promoCodeHint;

  /// No description provided for @promoCodeApplied.
  ///
  /// In ar, this message translates to:
  /// **'تم تطبيق الرمز الترويجي بنجاح'**
  String get promoCodeApplied;

  /// No description provided for @promoCodeInvalid.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال رمز خصم صالح'**
  String get promoCodeInvalid;

  /// No description provided for @subtotal.
  ///
  /// In ar, this message translates to:
  /// **'المجموع الفرعي'**
  String get subtotal;

  /// No description provided for @shippingFee.
  ///
  /// In ar, this message translates to:
  /// **'رسوم الشحن'**
  String get shippingFee;

  /// No description provided for @discountLabel.
  ///
  /// In ar, this message translates to:
  /// **'الخصم'**
  String get discountLabel;

  /// No description provided for @orderTotal.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي الكلي'**
  String get orderTotal;

  /// No description provided for @paymentMethod.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الدفع'**
  String get paymentMethod;

  /// No description provided for @selectPaymentMethod.
  ///
  /// In ar, this message translates to:
  /// **'اختر طريقة الدفع'**
  String get selectPaymentMethod;

  /// No description provided for @shippingAddress.
  ///
  /// In ar, this message translates to:
  /// **'عنوان التوصيل'**
  String get shippingAddress;

  /// No description provided for @noAddressSelected.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم تحديد عنوان توصيل'**
  String get noAddressSelected;

  /// No description provided for @addAddressToCheckout.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إضافة عنوان توصيل لإتمام الطلب'**
  String get addAddressToCheckout;

  /// No description provided for @paymentSuccessful.
  ///
  /// In ar, this message translates to:
  /// **'تم تأكيد الطلب بنجاح!'**
  String get paymentSuccessful;

  /// No description provided for @paymentSuccessfulSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'شكراً لطلبك! سيتم تجهيز شحنتك وإرسالها قريباً.'**
  String get paymentSuccessfulSubtitle;

  /// No description provided for @cashOnDelivery.
  ///
  /// In ar, this message translates to:
  /// **'الدفع عند الاستلام'**
  String get cashOnDelivery;

  /// No description provided for @creditCard.
  ///
  /// In ar, this message translates to:
  /// **'بطاقة ائتمانية'**
  String get creditCard;

  /// No description provided for @applePay.
  ///
  /// In ar, this message translates to:
  /// **'Apple Pay'**
  String get applePay;

  /// No description provided for @mada.
  ///
  /// In ar, this message translates to:
  /// **'مدى'**
  String get mada;

  /// No description provided for @paypal.
  ///
  /// In ar, this message translates to:
  /// **'PayPal'**
  String get paypal;

  /// No description provided for @kuraimi.
  ///
  /// In ar, this message translates to:
  /// **'بنك الكريمي (كريمي جوال)'**
  String get kuraimi;

  /// No description provided for @oneCash.
  ///
  /// In ar, this message translates to:
  /// **'محفظة ون كاش (OneCash)'**
  String get oneCash;

  /// No description provided for @mfloos.
  ///
  /// In ar, this message translates to:
  /// **'محفظة إم فلوس (mFloos)'**
  String get mfloos;

  /// No description provided for @floosak.
  ///
  /// In ar, this message translates to:
  /// **'محفظة فلوسك (Floosak)'**
  String get floosak;

  /// No description provided for @jaib.
  ///
  /// In ar, this message translates to:
  /// **'محفظة جيب (Jaib)'**
  String get jaib;

  /// No description provided for @jawali.
  ///
  /// In ar, this message translates to:
  /// **'محفظة جوالي (Jawali)'**
  String get jawali;

  /// No description provided for @exchangeTransfer.
  ///
  /// In ar, this message translates to:
  /// **'حوالة صرافة (النجم / الامتياز / الحزمي)'**
  String get exchangeTransfer;

  /// No description provided for @paymentReference.
  ///
  /// In ar, this message translates to:
  /// **'رقم الحوالة أو العملية'**
  String get paymentReference;

  /// No description provided for @paymentReferenceHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم العملية أو الحوالة لتأكيد الدفع'**
  String get paymentReferenceHint;

  /// No description provided for @kuraimiAccountInfo.
  ///
  /// In ar, this message translates to:
  /// **'حساب الكريمي مميز: 12345678 باسم SHANZA'**
  String get kuraimiAccountInfo;

  /// No description provided for @oneCashAccountInfo.
  ///
  /// In ar, this message translates to:
  /// **'رقم ون كاش: 733271647 باسم SHANZA'**
  String get oneCashAccountInfo;

  /// No description provided for @mfloosAccountInfo.
  ///
  /// In ar, this message translates to:
  /// **'رقم إم فلوس: 733271647 باسم SHANZA'**
  String get mfloosAccountInfo;

  /// No description provided for @exchangeTransferInfo.
  ///
  /// In ar, this message translates to:
  /// **'أرسل الحوالة باسم: إدارة SHANZA - هاتف: 733271647 (النجم أو الامتياز)'**
  String get exchangeTransferInfo;

  /// No description provided for @ordersTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get ordersTitle;

  /// No description provided for @ordersEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات حتى الآن'**
  String get ordersEmpty;

  /// No description provided for @ordersEmptySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'عند إتمام أول طلب لك ستظهر تفاصيله هنا.'**
  String get ordersEmptySubtitle;

  /// No description provided for @orderNumberLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الطلب'**
  String get orderNumberLabel;

  /// No description provided for @copyOrderNumber.
  ///
  /// In ar, this message translates to:
  /// **'نسخ رقم الطلب'**
  String get copyOrderNumber;

  /// No description provided for @orderNumberCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ رقم الطلب بنجاح'**
  String get orderNumberCopied;

  /// No description provided for @shippingDateLabel.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الطلب'**
  String get shippingDateLabel;

  /// No description provided for @orderItemsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} منتجات'**
  String orderItemsCount(int count);

  /// No description provided for @cancelOrder.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب'**
  String get cancelOrder;

  /// No description provided for @orderCancelled.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء الطلب بنجاح'**
  String get orderCancelled;

  /// No description provided for @statusPending.
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة'**
  String get statusPending;

  /// No description provided for @statusConfirmed.
  ///
  /// In ar, this message translates to:
  /// **'تم التأكيد'**
  String get statusConfirmed;

  /// No description provided for @statusProcessing.
  ///
  /// In ar, this message translates to:
  /// **'قيد التجهيز'**
  String get statusProcessing;

  /// No description provided for @statusShipped.
  ///
  /// In ar, this message translates to:
  /// **'خرج للتوصيل'**
  String get statusShipped;

  /// No description provided for @statusDelivered.
  ///
  /// In ar, this message translates to:
  /// **'تم التسليم'**
  String get statusDelivered;

  /// No description provided for @statusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغي'**
  String get statusCancelled;

  /// No description provided for @statusRefunded.
  ///
  /// In ar, this message translates to:
  /// **'مسترجع'**
  String get statusRefunded;

  /// No description provided for @accountTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get accountTitle;

  /// No description provided for @accountSettings.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الحساب'**
  String get accountSettings;

  /// No description provided for @appSettings.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات التطبيق'**
  String get appSettings;

  /// No description provided for @myAddresses.
  ///
  /// In ar, this message translates to:
  /// **'عناويني'**
  String get myAddresses;

  /// No description provided for @myAddressesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديد وإدارة عناوين التوصيل'**
  String get myAddressesSubtitle;

  /// No description provided for @myCart.
  ///
  /// In ar, this message translates to:
  /// **'سلتي'**
  String get myCart;

  /// No description provided for @myCartSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة وحذف المنتجات والانتقال للدفع'**
  String get myCartSubtitle;

  /// No description provided for @myOrders.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get myOrders;

  /// No description provided for @myOrdersSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'متابعة الطلبات الحالية والمكتملة'**
  String get myOrdersSubtitle;

  /// No description provided for @bankAccount.
  ///
  /// In ar, this message translates to:
  /// **'الحساب البنكي'**
  String get bankAccount;

  /// No description provided for @bankAccountSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'إدارة وسائل السحب والتحويل البنكي'**
  String get bankAccountSubtitle;

  /// No description provided for @myCoupons.
  ///
  /// In ar, this message translates to:
  /// **'قسائمي'**
  String get myCoupons;

  /// No description provided for @myCouponsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'عرض جميع كوبونات الخصم المتاحة'**
  String get myCouponsSubtitle;

  /// No description provided for @notifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notifications;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'إدارة تنبيهات الطلبات والعروض'**
  String get notificationsSubtitle;

  /// No description provided for @accountPrivacy.
  ///
  /// In ar, this message translates to:
  /// **'خصوصية الحساب'**
  String get accountPrivacy;

  /// No description provided for @accountPrivacySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'إدارة استخدام البيانات والحسابات المرتبطة'**
  String get accountPrivacySubtitle;

  /// No description provided for @uploadData.
  ///
  /// In ar, this message translates to:
  /// **'مزامنة البيانات'**
  String get uploadData;

  /// No description provided for @uploadDataSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديث بياناتك مع الخادم'**
  String get uploadDataSubtitle;

  /// No description provided for @geolocation.
  ///
  /// In ar, this message translates to:
  /// **'الموقع الجغرافي'**
  String get geolocation;

  /// No description provided for @geolocationSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تخصيص التوصيات حسب موقعك'**
  String get geolocationSubtitle;

  /// No description provided for @safeMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الآمن'**
  String get safeMode;

  /// No description provided for @safeModeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'نتائج بحث آمنة لجميع الأعمار'**
  String get safeModeSubtitle;

  /// No description provided for @hdImageQuality.
  ///
  /// In ar, this message translates to:
  /// **'جودة صور عالية'**
  String get hdImageQuality;

  /// No description provided for @hdImageQualitySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'عرض صور المنتجات بأعلى دقة'**
  String get hdImageQualitySubtitle;

  /// No description provided for @comingSoonMessage.
  ///
  /// In ar, this message translates to:
  /// **'هذه الميزة ستتوفر قريباً'**
  String get comingSoonMessage;

  /// No description provided for @profileTitle.
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي'**
  String get profileTitle;

  /// No description provided for @changeProfilePicture.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الصورة الشخصية'**
  String get changeProfilePicture;

  /// No description provided for @profileInformation.
  ///
  /// In ar, this message translates to:
  /// **'معلومات الحساب'**
  String get profileInformation;

  /// No description provided for @personalInformation.
  ///
  /// In ar, this message translates to:
  /// **'المعلومات الشخصية'**
  String get personalInformation;

  /// No description provided for @userId.
  ///
  /// In ar, this message translates to:
  /// **'معرّف المستخدم'**
  String get userId;

  /// No description provided for @copiedToClipboard.
  ///
  /// In ar, this message translates to:
  /// **'تم النسخ إلى الحافظة'**
  String get copiedToClipboard;

  /// No description provided for @editName.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الاسم'**
  String get editName;

  /// No description provided for @editPhone.
  ///
  /// In ar, this message translates to:
  /// **'تعديل رقم الجوال'**
  String get editPhone;

  /// No description provided for @profileUpdatedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الملف الشخصي بنجاح'**
  String get profileUpdatedSuccess;

  /// No description provided for @deleteAccount.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد من رغبتك في حذف الحساب؟'**
  String get deleteAccountConfirm;

  /// No description provided for @notProvided.
  ///
  /// In ar, this message translates to:
  /// **'غير محدد'**
  String get notProvided;

  /// No description provided for @addressesTitle.
  ///
  /// In ar, this message translates to:
  /// **'العناوين'**
  String get addressesTitle;

  /// No description provided for @addNewAddressTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة عنوان جديد'**
  String get addNewAddressTitle;

  /// No description provided for @addressesEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عناوين محفوظة'**
  String get addressesEmpty;

  /// No description provided for @addressesEmptySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أضف عنوان توصيل جديد لتسهيل إتمام الطلبات.'**
  String get addressesEmptySubtitle;

  /// No description provided for @street.
  ///
  /// In ar, this message translates to:
  /// **'الشارع / الحي'**
  String get street;

  /// No description provided for @postalCode.
  ///
  /// In ar, this message translates to:
  /// **'الرمز البريدي (اختياري)'**
  String get postalCode;

  /// No description provided for @city.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get city;

  /// No description provided for @state.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة / المديرية'**
  String get state;

  /// No description provided for @country.
  ///
  /// In ar, this message translates to:
  /// **'الدولة'**
  String get country;

  /// No description provided for @governorate.
  ///
  /// In ar, this message translates to:
  /// **'المحافظة'**
  String get governorate;

  /// No description provided for @selectGovernorate.
  ///
  /// In ar, this message translates to:
  /// **'اختر المحافظة'**
  String get selectGovernorate;

  /// No description provided for @district.
  ///
  /// In ar, this message translates to:
  /// **'المديرية / المنطقة'**
  String get district;

  /// No description provided for @nearestLandmark.
  ///
  /// In ar, this message translates to:
  /// **'أقرب معلم بارز'**
  String get nearestLandmark;

  /// No description provided for @nearestLandmarkHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: بجوار مدرسة كذا، خلف سوبرماركت...'**
  String get nearestLandmarkHint;

  /// No description provided for @pinLocationOnMap.
  ///
  /// In ar, this message translates to:
  /// **'تحديد موقعي الحالي (GPS)'**
  String get pinLocationOnMap;

  /// No description provided for @locationPinnedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم التقاط موقعك بدقة بنجاح'**
  String get locationPinnedSuccess;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In ar, this message translates to:
  /// **'يرجى منح صلاحية الوصول للموقع الجغرافي'**
  String get locationPermissionDenied;

  /// No description provided for @alternatePhone.
  ///
  /// In ar, this message translates to:
  /// **'رقم هاتف بديل أو واتساب للتوصيل'**
  String get alternatePhone;

  /// No description provided for @setAsDefaultAddress.
  ///
  /// In ar, this message translates to:
  /// **'تعيين كعنوان افتراضي'**
  String get setAsDefaultAddress;

  /// No description provided for @addressAddedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة العنوان بنجاح'**
  String get addressAddedSuccess;

  /// No description provided for @addressDeletedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف العنوان'**
  String get addressDeletedSuccess;

  /// No description provided for @notificationsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إشعارات حالياً'**
  String get notificationsEmpty;

  /// No description provided for @markAllRead.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الكل كمقروء'**
  String get markAllRead;

  /// No description provided for @currencySymbol.
  ///
  /// In ar, this message translates to:
  /// **'ر.ي'**
  String get currencySymbol;

  /// No description provided for @orderViaWhatsApp.
  ///
  /// In ar, this message translates to:
  /// **'طلب سريع عبر الواتساب'**
  String get orderViaWhatsApp;

  /// No description provided for @shareViaWhatsApp.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة عبر الواتساب'**
  String get shareViaWhatsApp;

  /// No description provided for @whatsAppSupport.
  ///
  /// In ar, this message translates to:
  /// **'خدمة العملاء (واتساب)'**
  String get whatsAppSupport;

  /// No description provided for @whatsAppOrderHeader.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً SHANZA، أود طلب هذا المنتج:'**
  String get whatsAppOrderHeader;

  /// No description provided for @guestCartNotice.
  ///
  /// In ar, this message translates to:
  /// **'تتسوق كزائر - يمكنك المتابعة بحرية'**
  String get guestCartNotice;

  /// No description provided for @colorLabel.
  ///
  /// In ar, this message translates to:
  /// **'اللون'**
  String get colorLabel;

  /// No description provided for @sizeLabel.
  ///
  /// In ar, this message translates to:
  /// **'المقاس'**
  String get sizeLabel;

  /// No description provided for @errorTitle.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ'**
  String get errorTitle;

  /// No description provided for @cancelOrderConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب'**
  String get cancelOrderConfirmTitle;

  /// No description provided for @cancelOrderConfirmMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد من إلغاء هذا الطلب؟ لن تتمكن من التراجع عن هذا الإجراء.'**
  String get cancelOrderConfirmMessage;

  /// No description provided for @deleteAddressConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف العنوان'**
  String get deleteAddressConfirmTitle;

  /// No description provided for @deleteAddressConfirmMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد حذف هذا العنوان نهائياً من قائمة عناوينك؟'**
  String get deleteAddressConfirmMessage;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد من رغبتك في تسجيل الخروج من حسابك؟'**
  String get logoutConfirmMessage;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In ar, this message translates to:
  /// **'سيتم حذف حسابك وجميع بياناتك المرتبطة به بشكل نهائي عند تفعيل الخدمة.'**
  String get deleteAccountWarning;

  /// No description provided for @orderDetailsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الطلب'**
  String get orderDetailsTitle;

  /// No description provided for @itemsLabel.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات'**
  String get itemsLabel;

  /// No description provided for @appearance.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get appearance;

  /// No description provided for @appearanceSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر الوضع الفاتح أو الداكن أو حسب النظام'**
  String get appearanceSubtitle;

  /// No description provided for @themeSystem.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي (حسب النظام)'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الفاتح'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الداكن'**
  String get themeDark;

  /// No description provided for @backButtonTooltip.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get backButtonTooltip;

  /// No description provided for @closeButtonTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get closeButtonTooltip;

  /// No description provided for @clearSearchTooltip.
  ///
  /// In ar, this message translates to:
  /// **'مسح البحث'**
  String get clearSearchTooltip;

  /// No description provided for @togglePasswordTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إظهار أو إخفاء كلمة المرور'**
  String get togglePasswordTooltip;

  /// No description provided for @addToWishlistTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إضافة إلى المفضلة'**
  String get addToWishlistTooltip;

  /// No description provided for @removeFromWishlistTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من المفضلة'**
  String get removeFromWishlistTooltip;

  /// No description provided for @addToCartTooltip.
  ///
  /// In ar, this message translates to:
  /// **'أضف إلى السلة'**
  String get addToCartTooltip;

  /// No description provided for @shareProductTooltip.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة المنتج'**
  String get shareProductTooltip;

  /// No description provided for @removeFromCartTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من السلة'**
  String get removeFromCartTooltip;

  /// No description provided for @increaseQuantityTooltip.
  ///
  /// In ar, this message translates to:
  /// **'زيادة الكمية'**
  String get increaseQuantityTooltip;

  /// No description provided for @decreaseQuantityTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إنقاص الكمية'**
  String get decreaseQuantityTooltip;

  /// No description provided for @openCartTooltip.
  ///
  /// In ar, this message translates to:
  /// **'عرض سلة التسوق'**
  String get openCartTooltip;

  /// No description provided for @nextPageTooltip.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get nextPageTooltip;

  /// No description provided for @openNotificationsTooltip.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get openNotificationsTooltip;

  /// No description provided for @openSettingsTooltip.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get openSettingsTooltip;

  /// No description provided for @liveChatSupport.
  ///
  /// In ar, this message translates to:
  /// **'محادثة الدعم المباشر'**
  String get liveChatSupport;

  /// No description provided for @liveChatSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مباشرة مع خدمة عملاء شأنزا'**
  String get liveChatSubtitle;

  /// No description provided for @onlineNow.
  ///
  /// In ar, this message translates to:
  /// **'متاح الآن'**
  String get onlineNow;

  /// No description provided for @typeMessageHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رسالتك هنا...'**
  String get typeMessageHint;

  /// No description provided for @supportTitle.
  ///
  /// In ar, this message translates to:
  /// **'خدمة العملاء'**
  String get supportTitle;

  /// No description provided for @chatEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع خدمة العملاء'**
  String get chatEmptyTitle;

  /// No description provided for @chatEmptySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك! فريق خدمة عملاء شأنزا جاهز لمساعدتك في أي استفسار أو متابعة لطلبك.'**
  String get chatEmptySubtitle;

  /// No description provided for @chatLoginPrompt.
  ///
  /// In ar, this message translates to:
  /// **'يرجى تسجيل الدخول لبدء محادثة مباشرة وحفظ رسائلك.'**
  String get chatLoginPrompt;

  /// No description provided for @chatQuickHelpOrder.
  ///
  /// In ar, this message translates to:
  /// **'📦 استفسار عن حالة طلب'**
  String get chatQuickHelpOrder;

  /// No description provided for @chatQuickHelpShipping.
  ///
  /// In ar, this message translates to:
  /// **'🚚 مواعيد وأسعار التوصيل'**
  String get chatQuickHelpShipping;

  /// No description provided for @chatQuickHelpPayment.
  ///
  /// In ar, this message translates to:
  /// **'💳 طرق الدفع والتحويل المتاحة'**
  String get chatQuickHelpPayment;

  /// No description provided for @chatQuickHelpReturn.
  ///
  /// In ar, this message translates to:
  /// **'🔄 سياسة الاستبدال والاسترجاع'**
  String get chatQuickHelpReturn;

  /// No description provided for @chatWhatsAppDirect.
  ///
  /// In ar, this message translates to:
  /// **'محادثة واتساب سريعة'**
  String get chatWhatsAppDirect;

  /// No description provided for @sendButtonTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرسالة'**
  String get sendButtonTooltip;

  /// No description provided for @failedToSendMessage.
  ///
  /// In ar, this message translates to:
  /// **'تعذر إرسال الرسالة، يرجى المحاولة لاحقاً'**
  String get failedToSendMessage;

  /// No description provided for @policiesAndTerms.
  ///
  /// In ar, this message translates to:
  /// **'السياسات والأحكام'**
  String get policiesAndTerms;

  /// No description provided for @privacyPolicySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'عرض بنود حماية سرية بياناتك الشخصية'**
  String get privacyPolicySubtitle;

  /// No description provided for @termsAndConditions.
  ///
  /// In ar, this message translates to:
  /// **'الشروط والأحكام'**
  String get termsAndConditions;

  /// No description provided for @termsAndConditionsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'عرض شروط الخدمة وسياسة الاستخدام العادل'**
  String get termsAndConditionsSubtitle;

  /// No description provided for @aboutApp.
  ///
  /// In ar, this message translates to:
  /// **'عن التطبيق'**
  String get aboutApp;

  /// No description provided for @aboutAppSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار وفريق التطوير Silicon Apex'**
  String get aboutAppSubtitle;

  /// No description provided for @signInOrCreateAccount.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول / إنشاء حساب'**
  String get signInOrCreateAccount;

  /// No description provided for @aboutAppDescription.
  ///
  /// In ar, this message translates to:
  /// **'منصة التسوق الإلكتروني الرائدة في اليمن، تجمع بين أصالة التراث اليمني وأحدث معايير Apple HIG العالمية.'**
  String get aboutAppDescription;

  /// No description provided for @developedBy.
  ///
  /// In ar, this message translates to:
  /// **'فريق التطوير'**
  String get developedBy;

  /// No description provided for @developerTeamName.
  ///
  /// In ar, this message translates to:
  /// **'Silicon Apex'**
  String get developerTeamName;

  /// No description provided for @versionLabel.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار 1.0.0'**
  String get versionLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
