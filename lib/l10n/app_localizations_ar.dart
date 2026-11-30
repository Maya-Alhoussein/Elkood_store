// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'متجر الكود';

  @override
  String get welcomeBack => 'أهلاً بعودتك';

  @override
  String get loginSubtitle => 'سجّل الدخول لمتابعة التسوق';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get registerSubtitle => 'انضم إلينا وابدأ التسوق خلال ثوانٍ';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get lastName => 'الكنية';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get phone => 'رقم الهاتف';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء الحساب';

  @override
  String get noAccount => 'ليس لديك حساب؟';

  @override
  String get haveAccount => 'لديك حساب بالفعل؟';

  @override
  String get useDemoAccount => 'استخدم الحساب التجريبي';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get invalidEmail => 'أدخل بريداً إلكترونياً صحيحاً';

  @override
  String get invalidPhone => 'أدخل رقم هاتف صحيحاً';

  @override
  String get passwordTooShort => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get passwordsDontMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get usernameNoSpaces => 'لا يمكن أن يحتوي اسم المستخدم على مسافات';

  @override
  String get products => 'المنتجات';

  @override
  String get discover => 'اكتشف';

  @override
  String get discoverSubtitle => 'اعثر على أفضل المنتجات لك';

  @override
  String get searchHint => 'ابحث عن منتج...';

  @override
  String get allCategories => 'الكل';

  @override
  String get noSearchResults => 'لا توجد منتجات مطابقة لبحثك';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get somethingWentWrong => 'حدث خطأ ما';

  @override
  String get addToCart => 'أضف إلى السلة';

  @override
  String get addedToCart => 'تمت الإضافة إلى السلة';

  @override
  String get inCart => 'في السلة';

  @override
  String get description => 'الوصف';

  @override
  String reviews(int count) {
    return '$count تقييم';
  }

  @override
  String get cart => 'السلة';

  @override
  String get cartEmpty => 'سلتك فارغة';

  @override
  String get cartEmptySubtitle => 'تصفح المنتجات وأضف ما يعجبك';

  @override
  String get browseProducts => 'تصفح المنتجات';

  @override
  String get total => 'المجموع';

  @override
  String get saveCart => 'حفظ السلة';

  @override
  String get cartSaved => 'تم حفظ السلة بنجاح';

  @override
  String get clearCart => 'إفراغ السلة';

  @override
  String get clearCartConfirm => 'هل تريد إزالة جميع المنتجات من السلة؟';

  @override
  String get removedFromCart => 'تمت الإزالة من السلة';

  @override
  String get undo => 'تراجع';

  @override
  String get savedCarts => 'السلات المحفوظة';

  @override
  String get noSavedCarts => 'لا توجد سلات محفوظة بعد';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتج',
      few: '$count منتجات',
      two: 'منتجان',
      one: 'منتج واحد',
    );
    return '$_temp0';
  }

  @override
  String cartNumber(int id) {
    return 'سلة رقم $id';
  }

  @override
  String get fromServer => 'من الخادم';

  @override
  String get savedOnDevice => 'محفوظة';

  @override
  String get loadIntoCart => 'أضف الكل إلى السلة';

  @override
  String get loadedIntoCart => 'تمت إضافة المنتجات إلى سلتك';

  @override
  String get deleteCart => 'حذف السلة';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get userId => 'رقم المستخدم';

  @override
  String get address => 'العنوان';

  @override
  String get language => 'اللغة';

  @override
  String get languageName => 'العربية';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirm => 'هل أنت متأكد أنك تريد تسجيل الخروج؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get notProvided => 'غير متوفر';

  @override
  String get errorTimeout => 'انتهت مهلة الاتصال. يرجى المحاولة مرة أخرى.';

  @override
  String get errorNoConnection =>
      'لا يوجد اتصال بالإنترنت. يرجى التحقق من الشبكة.';

  @override
  String get errorInvalidCredentials =>
      'اسم المستخدم أو كلمة المرور غير صحيحة.';

  @override
  String get errorUsernameTaken => 'اسم المستخدم هذا مستخدم بالفعل.';

  @override
  String errorServer(String code) {
    return 'خطأ في الخادم ($code). يرجى المحاولة لاحقاً.';
  }

  @override
  String get errorUnknown => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String hello(String name) {
    return 'مرحباً، $name 👋';
  }

  @override
  String productsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتج',
      many: '$count منتجاً',
      few: '$count منتجات',
      two: 'منتجان',
      one: 'منتج واحد',
      zero: 'لا توجد منتجات',
    );
    return '$_temp0';
  }
}
