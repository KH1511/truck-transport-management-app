import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['fr', 'ar', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? frText = '',
    String? arText = '',
    String? enText = '',
  }) =>
      [frText, arText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // firstpage
  {
    '6hqlev5u': {
      'fr': 'Choisissez la langue',
      'ar': 'اختر اللغة',
      'en': 'Choose language',
    },
    'k6osyzu5': {
      'fr': 'Français',
      'ar': 'Français',
      'en': 'Français',
    },
    'pdfpd5qx': {
      'fr': 'العربية',
      'ar': 'العربية',
      'en': 'العربية',
    },
    '4728lcyh': {
      'fr': 'English',
      'ar': 'English',
      'en': 'English',
    },
    'fmfqeyc8': {
      'fr': 'Home',
      'ar': 'الصفحة الرئيسية',
      'en': 'Home',
    },
  },
  // home
  {
    'iayu7fnn': {
      'fr': 'Créer un compte',
      'ar': 'إفتح حساب',
      'en': 'Create an account',
    },
    '3voqgfh5': {
      'fr': 'Chauffeur',
      'ar': 'سائق',
      'en': 'Driver',
    },
    'fkkg6nkn': {
      'fr': 'Client',
      'ar': 'زبون',
      'en': 'Customer',
    },
    'fhqrpken': {
      'fr': 'S\'identifier',
      'ar': 'تسجيل الدخول',
      'en': 'Login',
    },
    'euoy288o': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // ChouffeurAuth_Identifie
  {
    'urbw3u8d': {
      'fr': 'Courti',
      'ar': 'Courti',
      'en': 'Courti',
    },
    'ysmrjhjj': {
      'fr': 'CRÉER UN COMPTE CHAUFFEUR',
      'ar': 'إنشاء حساب سائق',
      'en': 'CREATE A DRIVER ACCOUNT',
    },
    'wl0pa85r': {
      'fr': 'Entrer votre numéro de téléphone',
      'ar': 'أدخل رقم هاتفك',
      'en': 'Enter your phone number',
    },
    'nmhzgh5d': {
      'fr': 'Numéro de téléphone',
      'ar': 'رقم الهاتف',
      'en': 'Phone number',
    },
    'eur0bpns': {
      'fr': '0600000000',
      'ar': '',
      'en': '',
    },
    'wu8jue9g': {
      'fr': 'CRÉER',
      'ar': 'إنشاء ',
      'en': 'CREATE',
    },
    'xiw0xrg8': {
      'fr': 'En créant un compte vous acceptez notre',
      'ar': '',
      'en': '',
    },
    'u7rzj76g': {
      'fr': 'politique de confidentialité !',
      'ar': '',
      'en': '',
    },
    'nvtyh0c1': {
      'fr': 'S\'identifier',
      'ar': 'تسجيل الدخول',
      'en': 'Login',
    },
    '9mriloj4': {
      'fr': 'Profil',
      'ar': 'الملف الشخصي',
      'en': 'Profile',
    },
  },
  // ClientAuth_Identifie
  {
    'hd7wrq39': {
      'fr': 'Courti',
      'ar': 'Courti',
      'en': 'Courti',
    },
    't1sypujy': {
      'fr': 'CRÉER UN COMPTE CLIENT',
      'ar': 'إنشاء حساب زبون',
      'en': 'CREATE A CUSTOMER ACCOUNT',
    },
    'kpay9sll': {
      'fr': 'Entrer votre numéro de téléphone',
      'ar': 'أدخل رقم هاتفك',
      'en': 'Enter your phone number',
    },
    'ixins8s5': {
      'fr': 'Numéro de téléphone',
      'ar': 'رقم الهاتف',
      'en': 'Phone number',
    },
    'zgp81o3a': {
      'fr': '0600000000',
      'ar': '',
      'en': '',
    },
    'l76thgie': {
      'fr': 'CRÉER',
      'ar': 'إنشاء ',
      'en': 'CREATE',
    },
    'c2bxmsic': {
      'fr': 'En créant un compte vous acceptez notre',
      'ar': '',
      'en': '',
    },
    'majvvbc3': {
      'fr': 'politique de confidentialité !',
      'ar': '',
      'en': '',
    },
    '3m5mfe2n': {
      'fr': 'S\'identifier',
      'ar': 'تسجيل الدخول',
      'en': 'LOGIN',
    },
    '4981nxua': {
      'fr': 'Profil',
      'ar': 'الملف الشخصي',
      'en': 'Profile',
    },
  },
  // identifie
  {
    'kl5g7j4f': {
      'fr': 'Courti',
      'ar': 'Courti',
      'en': 'Courti',
    },
    'zptruwlq': {
      'fr': 'S\'IDENTIFIER',
      'ar': 'تسجيل الدخول',
      'en': 'LOG IN',
    },
    'vhfnd789': {
      'fr': 'Entrer votre numéro de téléphone',
      'ar': 'أدخل رقم هاتفك',
      'en': 'Enter your phone number',
    },
    'xifmu9qi': {
      'fr': 'Numéro de téléphone',
      'ar': 'رقم الهاتف',
      'en': 'Phone number',
    },
    '0ypgirdu': {
      'fr': '0600000000',
      'ar': '',
      'en': '',
    },
    'ql2oegav': {
      'fr': 'S\'IDENTIFIER',
      'ar': 'تسجيل الدخول',
      'en': 'LOG IN',
    },
    '129mpo2c': {
      'fr': 'CRÉER UN COMPTE',
      'ar': 'إفتح حساب',
      'en': 'CREATE AN ACCOUNT',
    },
    '7fp7u8ok': {
      'fr': 'Chauffeur',
      'ar': 'سائق',
      'en': 'Driver',
    },
    'sjvid37a': {
      'fr': 'Client',
      'ar': 'زبون',
      'en': 'Customer',
    },
    '8rfw28xe': {
      'fr': 'Profil',
      'ar': 'الملف الشخصي',
      'en': 'Profile',
    },
  },
  // verifiernemurochauffup
  {
    'qdrwkf2h': {
      'fr': 'Un code à 6 chiffres a été envoyé sur votre téléphone',
      'ar': 'تم إرسال رمز مكون من 6 أرقام إلى هاتفك',
      'en': 'A 6-digit code has been sent to your phone',
    },
    'xeh1zns4': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'duh18n1h': {
      'fr': '000000',
      'ar': '000000',
      'en': '000000',
    },
    '3590lwm9': {
      'fr': 'vérifier',
      'ar': 'التحقق ',
      'en': 'check',
    },
    'jcmg7az3': {
      'fr': 'CODE DE VERIFICATION',
      'ar': 'رمز التحقق',
      'en': 'VERIFICATION CODE',
    },
    '15769d2i': {
      'fr': 'Home',
      'ar': 'Home',
      'en': 'Home',
    },
  },
  // verifiernemurochauffin
  {
    't7s3vlay': {
      'fr': 'Un code à 6 chiffres a été envoyé sur votre téléphone',
      'ar': 'تم إرسال رمز مكون من 6 أرقام إلى هاتفك',
      'en': 'A 6-digit code has been sent to your phone',
    },
    'xs68se4n': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'sutrc1qi': {
      'fr': '000000',
      'ar': '000000',
      'en': '000000',
    },
    'b4a8piez': {
      'fr': 'vérifier',
      'ar': 'التحقق',
      'en': 'check',
    },
    'oto7fmid': {
      'fr': 'CODE DE VERIFICATION',
      'ar': 'رمز التحقق',
      'en': 'VERIFICATION CODE',
    },
    'h27uels1': {
      'fr': 'Home',
      'ar': 'Home',
      'en': 'Home',
    },
  },
  // verifiernemuroupClient
  {
    'ax2wj2fs': {
      'fr': 'CODE DE VERIFICATION',
      'ar': 'رمز التحقق',
      'en': 'VERIFICATION CODE',
    },
    'koohn8xs': {
      'fr': 'Un code à 6 chiffres a été envoyé sur votre téléphone',
      'ar': 'تم إرسال رمز مكون من 6 أرقام إلى هاتفك',
      'en': 'A 6-digit code has been sent to your phone',
    },
    'naodu368': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    '6zp0gpa5': {
      'fr': '000000',
      'ar': '000000',
      'en': '000000',
    },
    'srr8ztw0': {
      'fr': 'vérifier',
      'ar': 'التحقق ',
      'en': 'check',
    },
    '341oo82x': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // chaffeurinfo
  {
    'ouk3gq83': {
      'fr': 'informations sur le chauffeur ',
      'ar': 'معلومات السائق',
      'en': 'driver information',
    },
    '5km1h0ao': {
      'fr': 'entrer les information suivantes',
      'ar': 'أدخل المعلومات التالية',
      'en': 'enter the following information',
    },
    '7eqhs9u5': {
      'fr': 'Entrer votre nom',
      'ar': 'أدخل الاسم',
      'en': 'ENTER NAME',
    },
    'pt6di5pf': {
      'fr': 'Entrer votre age',
      'ar': 'أدخل العمر',
      'en': 'ENTER AGE',
    },
    '4bzgeco9': {
      'fr': 'Nombre d\'années d\'expérience',
      'ar': 'عدد سنوات الخبرة',
      'en': 'Number of years of experience',
    },
    '4e4x60ar': {
      'fr': 'Ajouter une description',
      'ar': 'إضافة وصف',
      'en': 'Add a description',
    },
    '2hvjjjjq': {
      'fr': 'Entrez une courte description de vous-même',
      'ar': 'أدخل وصفا موجزا عن نفسك',
      'en': 'Enter a short description of yourself',
    },
    'gbzhqc3v': {
      'fr': 'La ville',
      'ar': 'المدينة',
      'en': 'The city',
    },
    'lsj4vmxz': {
      'fr': 'CONFIRMER',
      'ar': 'تأكيد',
      'en': 'CONFIRM',
    },
    'y3z0y7w1': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // camionpage
  {
    'xm7pc6lw': {
      'fr': 'informations sur les camion',
      'ar': 'معلومات الشاحنة',
      'en': 'truck information',
    },
    '4m6k2uhp': {
      'fr': 'entrer les information suivantes',
      'ar': 'أدخل المعلومات التالية',
      'en': 'enter the following information',
    },
    '9fbpnxx4': {
      'fr': 'Ajouter une image de votre camion',
      'ar': 'أضف صورة لشاحنتك',
      'en': 'Add an image of your truck',
    },
    '1niggfh0': {
      'fr': 'Choisir le type de votre camion',
      'ar': 'اختر نوع شاحنتك',
      'en': 'Choose the type of your truck',
    },
    'qjkwq7h0': {
      'fr': 'Poids total autorisé en charge',
      'ar': 'الوزن الإجمالي المسموح به في الشحن',
      'en': 'TOTAL WEIGHT ALLOWED IN CHARGE',
    },
    '4ob1r54x': {
      'fr': 'moins de 20 tonnes',
      'ar': 'أقل من 20 طنا',
      'en': 'less than 20 tons',
    },
    'tulsp2d5': {
      'fr': '20 tonnes',
      'ar': '20 طن',
      'en': '20 tons',
    },
    'euny2non': {
      'fr': '21 tonnes',
      'ar': '21 طن',
      'en': '21 tons',
    },
    '0m2zb2ir': {
      'fr': '22 tonnes',
      'ar': '22 طن',
      'en': '22 tons',
    },
    'x1zyy6tg': {
      'fr': '23 tonnes',
      'ar': '23 طن',
      'en': '23 tons',
    },
    '2li8ue0d': {
      'fr': '24 tonnes',
      'ar': '24 طن',
      'en': '24 tons',
    },
    'h01xtibs': {
      'fr': '25 tonnes',
      'ar': '25 طن',
      'en': '25 tons',
    },
    'q1kimsnf': {
      'fr': '26 tonnes',
      'ar': '26 طن',
      'en': '26 tons',
    },
    'h0wo39h6': {
      'fr': '27 tonnes',
      'ar': '27 طن',
      'en': '27 tons',
    },
    'ls2ldekb': {
      'fr': '28 tonnes',
      'ar': '28 طن',
      'en': '28 tons',
    },
    'zmsyq27i': {
      'fr': '29 tonnes',
      'ar': '29 طن',
      'en': '29 tons',
    },
    '3h3br2fd': {
      'fr': '30 tonnes',
      'ar': '30 طن',
      'en': '30 tons',
    },
    '90gcxjr2': {
      'fr': '31 tonnes',
      'ar': '31 طن',
      'en': '31 tons',
    },
    'f4l7eujy': {
      'fr': '32 tonnes',
      'ar': '32 طن',
      'en': '32 tons',
    },
    'n4b3uqo1': {
      'fr': '33 tonnes',
      'ar': '33 طن',
      'en': '33 tons',
    },
    'zmvn1z76': {
      'fr': '34 tonnes',
      'ar': '34 طن',
      'en': '34 tons',
    },
    'bc9vxisq': {
      'fr': '35 tonnes',
      'ar': '35 طن',
      'en': '35 tons',
    },
    'k16ky28q': {
      'fr': 'plus de 35 tonnes',
      'ar': 'أكثر من 35 طنا',
      'en': 'more than 35 tons',
    },
    'k7tm4t6j': {
      'fr': 'CONFIRMER',
      'ar': 'تأكيد',
      'en': 'CONFIRM',
    },
    'a4wj5sou': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // clientinfo
  {
    'hwk1y2cx': {
      'fr': 'informations sur le client',
      'ar': 'معلومات الزبون',
      'en': 'customer information',
    },
    '6qq2bl4o': {
      'fr': 'Entrer les information suivantes',
      'ar': 'أدخل المعلومات التالية',
      'en': 'enter the following information',
    },
    'uelaqen3': {
      'fr': 'Entrer votre le nom',
      'ar': 'أدخل الاسم',
      'en': 'Enter your name',
    },
    'l3v6jawt': {
      'fr': 'Entrer votre profession',
      'ar': 'أدخل المهنة',
      'en': 'Enter your profession',
    },
    'n1pfha38': {
      'fr': 'La ville',
      'ar': 'المدينة',
      'en': 'The city',
    },
    'afdnhwl0': {
      'fr': 'CONFIRMER',
      'ar': 'تأكيد',
      'en': 'CONFIRM',
    },
    '18o8w7mg': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // CHAUFFEURSANNONCES
  {
    'vihdhez8': {
      'fr': 'LES ANNONCES',
      'ar': 'الإعلانات',
      'en': 'ANNOUNCEMENTS',
    },
    'uk6u0l3h': {
      'fr': ' CHAUFFEURS ANNONCES',
      'ar': 'إعلانات السائقين',
      'en': 'DRIVERS\'S ANNOUNCEMENTS',
    },
    'g6rwoqjc': {
      'fr': ' CLIENTS ANNONCES',
      'ar': 'إعلانات العملاء',
      'en': 'CUSTOMERS\'S ANNOUNCEMENTS',
    },
    '2z0iiec4': {
      'fr': 'Entrez le type de camion, la ville, le départ, la date de départ',
      'ar': 'أدخل نوع الشاحنة / مدينة المغادرة / تاريخ المغادرة',
      'en': 'Enter type of truck, city, departure, date of departure',
    },
    '39cp5sh4': {
      'fr': 'Type de camion',
      'ar': 'نوع الشاحنة',
      'en': 'type of truck',
    },
    'bsxz6fpk': {
      'fr': 'de',
      'ar': 'من',
      'en': 'from',
    },
    'ihakbq4n': {
      'fr': 'à',
      'ar': 'الى',
      'en': 'to',
    },
    'klrfl02d': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // CLIENTSANNONCES
  {
    '8mndd00t': {
      'fr': 'LES ANNONCES',
      'ar': 'الإعلانات',
      'en': 'ANNOUNCEMENTS',
    },
    'q5nsf142': {
      'fr': 'CHAUFFEURS ANNONCES',
      'ar': 'إعلانات السائقين',
      'en': 'DRIVERS ANNOUNECEMENTS',
    },
    '53lg05ts': {
      'fr': 'CLIENTS ANNONCES',
      'ar': 'إعلانات الزبناء',
      'en': 'CLIENTS ANNOUNCEMENTS',
    },
    'jbm2xte7': {
      'fr': 'Entrez le type de camion, la ville, le départ, la date de départ',
      'ar': 'أدخل نوع الشاحنة والمدينة والمغادرة وتاريخ المغادرة',
      'en': 'Enter truck type, city, departure, departure date',
    },
    'scfv7d09': {
      'fr': 'Type de camion ',
      'ar': 'نوع الشاحنة',
      'en': 'type of truck',
    },
    '9humkpne': {
      'fr': 'de',
      'ar': 'من',
      'en': 'From',
    },
    'bs2082tp': {
      'fr': 'à',
      'ar': 'الى',
      'en': 'To',
    },
    'nojh5w13': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // chauffeurProfile
  {
    'jziv7fel': {
      'fr': 'Chauffeur',
      'ar': 'سائق',
      'en': 'Driver',
    },
    '9krsrxma': {
      'fr': 'LE NOM',
      'ar': 'اسم',
      'en': 'THE NAME',
    },
    '9khira0u': {
      'fr': 'LE NOM',
      'ar': 'اسم',
      'en': 'THE NAME',
    },
    'u1cyexfc': {
      'fr': 'NUMERO DE TELEPHONE',
      'ar': 'رقم الهاتف',
      'en': 'PHONE NUMBER',
    },
    'yey3ylky': {
      'fr': 'NUMERO DE TELEPHONE',
      'ar': 'رقم الهاتف',
      'en': 'PHONE NUMBER',
    },
    'pxa9qrj2': {
      'fr': 'L\'AGE',
      'ar': 'سن',
      'en': 'AGE',
    },
    'yoebe31l': {
      'fr': 'L\'AGE',
      'ar': 'سن',
      'en': 'AGE',
    },
    't89drguz': {
      'fr': 'LA VILLE',
      'ar': 'المدينة',
      'en': 'THE CITY',
    },
    'isrwdgww': {
      'fr': 'LA VILLE',
      'ar': 'المدينة',
      'en': 'THE CITY',
    },
    'bgi89zzm': {
      'fr': 'Nombre d\'annees d\'experience',
      'ar': 'عدد سنوات الخبرة',
      'en': 'Number of years of experience',
    },
    '4z6h2lky': {
      'fr': 'Nombre d\'annees d\'experience',
      'ar': 'عدد سنوات الخبرة',
      'en': 'Number of years of experience',
    },
    'r9smegdi': {
      'fr': 'Description',
      'ar': 'وصف',
      'en': 'Description',
    },
    't3zrnhht': {
      'fr': 'Entrer votre description',
      'ar': 'أدخل الوصف الخاص بك',
      'en': 'Enter your description',
    },
    'lb64h9e6': {
      'fr': 'ENREGISTRER',
      'ar': 'للتسجيل',
      'en': 'SAVE',
    },
    '0o44816v': {
      'fr': ' Camion',
      'ar': 'شاحنة',
      'en': 'Truck',
    },
    '4gb9hylb': {
      'fr': 'TYPE DE CAMION',
      'ar': 'نوع الشاحنة',
      'en': 'TRUCK TYPE',
    },
    'nmdn7ld6': {
      'fr': 'TYPE DE CAMION',
      'ar': 'نوع الشاحنة',
      'en': 'TRUCK TYPE',
    },
    'fzv8herd': {
      'fr': 'PTAC',
      'ar': 'الوزن الاجمالي المسموح به',
      'en': 'PTAC',
    },
    'j7qe2lra': {
      'fr': 'PTAC',
      'ar': 'الوزن الاجمالي المسموح به',
      'en': 'PTAC',
    },
    'u051gkvg': {
      'fr': 'ENREGISTRER',
      'ar': 'للتسجيل',
      'en': 'SAVE',
    },
    'd203wi2x': {
      'fr': 'Annonces',
      'ar': 'الإعلانات',
      'en': 'Announcements',
    },
    'svpeb40i': {
      'fr': 'Type de camion   ',
      'ar': 'نوع الشاحنة',
      'en': 'type of truck',
    },
    '63b62rww': {
      'fr': 'de',
      'ar': 'من',
      'en': 'From',
    },
    'tgr0hjyd': {
      'fr': 'à',
      'ar': 'الى',
      'en': 'to',
    },
    'sp3w3gp4': {
      'fr': 'Editer le Profil',
      'ar': 'تعديل الملف الشخصي',
      'en': 'Edit Profile',
    },
    'zvy82bwa': {
      'fr': 'Ajouter une annonce',
      'ar': 'أضف إعلانًا',
      'en': 'Add an announcement',
    },
    'lp1fek0y': {
      'fr': 'les messages',
      'ar': 'الرسائل',
      'en': 'the messages',
    },
    'wcjvrvem': {
      'fr': 'Trouver un chauffeur',
      'ar': 'ابحث عن سائق',
      'en': 'Find a driver',
    },
    'vizxwl4k': {
      'fr': 'termes et conditions',
      'ar': 'ابحث عن سائق',
      'en': 'Find a driver',
    },
    '0n3rktjo': {
      'fr': 'se déconnecter',
      'ar': 'تسجيل الخروج',
      'en': 'Sign out',
    },
    'hec8ptvu': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // profileCLIENT
  {
    '69hr7m2k': {
      'fr': 'Editer Profil',
      'ar': 'تعديل الملف الشخصي',
      'en': 'Edit Profile',
    },
    '50aelpxq': {
      'fr': 'Ajouter une annonce',
      'ar': 'أضف إعلانًا',
      'en': 'Add an announcement',
    },
    'hozuzn3r': {
      'fr': 'Trouver un chauffeur',
      'ar': 'ابحث عن سائق',
      'en': 'Find a driver',
    },
    'klygd19p': {
      'fr': 'les messages',
      'ar': 'الرسائل',
      'en': 'the messages',
    },
    '8zevy72k': {
      'fr': 'liste des chauffeur favoris',
      'ar': 'قائمة السائقين المفضلة',
      'en': 'list of favorite drivers',
    },
    'wj1raybl': {
      'fr': 'termes et conditions',
      'ar': 'ابحث عن سائق',
      'en': 'Find a driver',
    },
    '0ta6385g': {
      'fr': 'se déconnecter',
      'ar': 'تسجيل الخروج',
      'en': 'Sign out',
    },
    'madn3ez2': {
      'fr': 'Changer',
      'ar': 'تغيير',
      'en': 'Change',
    },
    '7ctaj94z': {
      'fr': 'Enregistrer',
      'ar': 'حفظ',
      'en': 'Save',
    },
    'faqv53c7': {
      'fr': 'LE NUMERO DE TELEPHONE',
      'ar': 'رقم الهاتف',
      'en': 'TELEPHONE NUMBER',
    },
    '4zx84dk3': {
      'fr': 'LE NUMERO DE TELEPHONE',
      'ar': 'رقم الهاتف',
      'en': 'TELEPHONE NUMBER',
    },
    'eanrp79n': {
      'fr': 'LE NOM',
      'ar': 'اسم',
      'en': 'THE NAME',
    },
    'au93s7a6': {
      'fr': 'LE NOM',
      'ar': 'اسم',
      'en': 'THE NAME',
    },
    '7rnehdfm': {
      'fr': 'LA PROFESSION',
      'ar': 'العمل',
      'en': 'THE PROFESSION',
    },
    'b6v6vssg': {
      'fr': 'LA PROFESSION',
      'ar': 'العمل',
      'en': 'THE PROFESSION',
    },
    'wcan3s4v': {
      'fr': 'LA VILLE',
      'ar': 'المدينة',
      'en': 'THE CITY',
    },
    'ssu55wqj': {
      'fr': 'LA VILLE',
      'ar': 'المدينة',
      'en': 'THE CITY',
    },
    '60byxed9': {
      'fr': 'ENREGISTRER',
      'ar': 'حفظ',
      'en': 'save',
    },
    'xpbj5jog': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // messagespage
  {
    'jrsyayur': {
      'fr': ' les messages',
      'ar': 'الرسائل',
      'en': 'the messages',
    },
    '0v5nel2l': {
      'fr': 'Chats',
      'ar': 'المراسلة',
      'en': 'Chats',
    },
  },
  // AJOUTERANNONCE
  {
    'wtrpwe7i': {
      'fr': 'entrer le information suivantes',
      'ar': 'أدخل المعلومات التالية',
      'en': 'enter the following information',
    },
    'fa16gvb6': {
      'fr': ' L\'ANNONCE',
      'ar': 'الإعلان',
      'en': 'THE ANNOUNCEMENT',
    },
    'vxocbvxj': {
      'fr': 'ENTRER L\'ANNONCE',
      'ar': 'أدخل إعلان',
      'en': 'ENTER ANNOUNCEMENT',
    },
    'i50aw1ho': {
      'fr': 'la ville de départ',
      'ar': 'مدينة الوصول',
      'en': 'the city of arrival',
    },
    'rwfkefhd': {
      'fr': 'la ville d\'arrivée ',
      'ar': 'مدينة المغادرة',
      'en': 'departure city',
    },
    'bku3nex8': {
      'fr': 'ANNONCER ',
      'ar': 'أعلن',
      'en': 'ANNOUNCE',
    },
    'z5hvlg4c': {
      'fr': 'AJOUTER UNE ANNONCE',
      'ar': 'أضف إعلان',
      'en': 'ADD AN ANNOUNCEMENT',
    },
    'b1soffx1': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // LISTCHAUFFEURS
  {
    '8rkd9sph': {
      'fr': 'Entrer le nom, numero, ou la ville de chauffeur.',
      'ar': 'أدخل اسم السائق / الرقم / المدينة',
      'en': 'Enter driver name, number, or city.',
    },
    '2rm9yzcs': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // chat
  {
    'wqcgk7rp': {
      'fr': 'Group Chat',
      'ar': 'مجموعة محادثة',
      'en': 'Group Chat',
    },
    'hbyf4nvu': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // annonces
  {
    'icls46u9': {
      'fr': 'Type de camion   ',
      'ar': 'نوع الشاحنة',
      'en': 'type of truck',
    },
    'tv2h3w41': {
      'fr': 'de',
      'ar': 'من',
      'en': 'From',
    },
    'a1he13nf': {
      'fr': 'à',
      'ar': 'الى',
      'en': 'To',
    },
    'oz43kdhe': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // maps
  {
    'wx5gf6ci': {
      'fr': 'Rechercher dans google maps',
      'ar': 'البحث في خرائط جوجل',
      'en': 'Search in google maps',
    },
  },
  // favoris
  {
    '55xmftsp': {
      'fr': 'Chauffeurs préférés',
      'ar': 'السائقين المفضلين',
      'en': 'Preferred drivers',
    },
    'pr7il2ym': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // homepagechauffeur
  {
    'avehwhia': {
      'fr': 'Courti',
      'ar': 'Courti',
      'en': 'Courti',
    },
    'afvma14v': {
      'fr': 'Mon\nProfil',
      'ar': 'الملف\nالشخصي',
      'en': 'My \nprofile',
    },
    '20yehneh': {
      'fr': 'Chauffeurs\n Liste',
      'ar': 'قائمة\n السائقين',
      'en': 'Drivers\n List',
    },
    'bkdbyi5w': {
      'fr': 'Chauffeurs \nAnnonces',
      'ar': 'إعلانات\n السائقين',
      'en': 'Drivers \nAnnouncements',
    },
    'ntrdouy5': {
      'fr': 'Clients \n Annonces',
      'ar': 'إعلانات الزبناء',
      'en': 'Customers Announcements',
    },
    'wi9eq6kr': {
      'fr': 'Courti\nMap',
      'ar': 'خرائط كورتى',
      'en': 'Courti Maps',
    },
    'fp3k0wui': {
      'fr': 'Les message',
      'ar': 'أعلن \nعن رحلة',
      'en': 'Declare \na trip',
    },
    'dbcv5cz2': {
      'fr': 'Editer Profile',
      'ar': 'تعديل الملف الشخصي',
      'en': 'Edit Profile',
    },
    '2fygp568': {
      'fr': 'Ajouter une annonce',
      'ar': 'أضف إعلانًا',
      'en': 'Add an announcement',
    },
    'ues2al0v': {
      'fr': 'les messages',
      'ar': 'الرسائل',
      'en': 'the messages',
    },
    'of77b3co': {
      'fr': 'Trouver un chauffeur',
      'ar': 'ابحث عن سائق',
      'en': 'Find a driver',
    },
    'yujqj0an': {
      'fr': 'se déconnecter',
      'ar': 'تسجيل الخروج',
      'en': 'Sign out',
    },
    'veh9e4ke': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // homepageclient
  {
    'upjufkjv': {
      'fr': 'Courti',
      'ar': 'Courti',
      'en': 'Courti',
    },
    '0zzad4tv': {
      'fr': 'Mon\n profil',
      'ar': ' الملفي\n الشخصي',
      'en': 'My\n profile',
    },
    'y1ux6thm': {
      'fr': 'Chauffeurs\n Liste',
      'ar': 'قائمة \nالسائقين',
      'en': 'Drivers\n List',
    },
    'qdkfi3kq': {
      'fr': 'Chauffeurs\n Annonces',
      'ar': 'إعلانات\n السائقين',
      'en': 'Drivers \n Announcements',
    },
    'n6ghvpkg': {
      'fr': 'Clients \n Annonces',
      'ar': 'إعلانات \nالزبناء',
      'en': 'Customers Announcements',
    },
    'h7stqvof': {
      'fr': 'Courti\nMap',
      'ar': 'خرائط\n كورتى',
      'en': 'Courti\n Map',
    },
    'p4scchx4': {
      'fr': 'Chauffeurs\n favoris',
      'ar': 'السائقي\nن المفضلين',
      'en': 'Favorite\n drivers',
    },
    'xc5i47w0': {
      'fr': 'Editer Profile',
      'ar': 'تعديل الملف الشخصي',
      'en': 'Edit Profile',
    },
    'n74rnamf': {
      'fr': 'Ajouter une annonce',
      'ar': 'أضف إعلانًا',
      'en': 'Add an announcement',
    },
    'm258lh1u': {
      'fr': 'Trouver un chauffeur',
      'ar': 'ابحث عن سائق',
      'en': 'Find a driver',
    },
    'gs711ivx': {
      'fr': 'les messages',
      'ar': 'الرسائل',
      'en': 'the messages',
    },
    'emvr8t9y': {
      'fr': 'liste des chauffeur favoris',
      'ar': 'قائمة السائقين المفضلة',
      'en': 'list of favorite drivers',
    },
    'cu4s01s1': {
      'fr': 'se déconnecter',
      'ar': 'تسجيل الخروج',
      'en': 'Sign out',
    },
    'dncp7q50': {
      'fr': 'Home',
      'ar': 'مسكن',
      'en': 'Home',
    },
  },
  // client
  {
    'l98rg105': {
      'fr': 'la ville',
      'ar': 'المدينة',
      'en': 'the city',
    },
  },
  // listannoncesChauf
  {
    '6ltp6lxh': {
      'fr': 'Type de camion   ',
      'ar': 'نوع الشاحنة',
      'en': 'type of truck',
    },
    'icnq551m': {
      'fr': 'de',
      'ar': 'من',
      'en': 'From',
    },
    'li8msbkm': {
      'fr': 'à',
      'ar': 'الى',
      'en': 'To',
    },
  },
  // LiseAnnonceClient
  {
    '12pae106': {
      'fr': 'Type de camion   ',
      'ar': 'نوع الشاحنة',
      'en': 'type of truck',
    },
    '8dfgbqjp': {
      'fr': 'de',
      'ar': 'من',
      'en': 'From',
    },
    'ey1en72s': {
      'fr': 'à',
      'ar': 'الى',
      'en': 'To',
    },
  },
  // deconexion
  {
    '22pnqp6p': {
      'fr': 'Se déconnecter',
      'ar': 'تسجيل الخروج',
      'en': 'Sign out',
    },
    'mt8k90c5': {
      'fr': 'Annuler',
      'ar': 'الغاء',
      'en': 'cancel',
    },
  },
  // Chau_Profile
  {
    '61vzx84z': {
      'fr': 'La ville',
      'ar': 'المدينة',
      'en': 'The city',
    },
    'o9llenvt': {
      'fr': 'Annees d\'experiance',
      'ar': 'سنوات الخبرة',
      'en': 'Years of experience',
    },
    'nw9wmq5a': {
      'fr': 'Evaluations',
      'ar': 'التقييمات',
      'en': 'Ratings',
    },
    't5kbwjve': {
      'fr': 'À propos de',
      'ar': 'حول',
      'en': 'About',
    },
    'rjes2ktx': {
      'fr': ' le camion',
      'ar': 'الشاحنة',
      'en': 'the truck',
    },
    'hi0c66jb': {
      'fr': 'PTAC',
      'ar': 'الوزن الجمالي المسموح به',
      'en': 'PTAC',
    },
    'j8i9bffv': {
      'fr': 'Contacter le chauffeur',
      'ar': 'اتصل بالسائق',
      'en': 'Contact the driver',
    },
    '1l275f8i': {
      'fr': 'Appel',
      'ar': 'مكالمة',
      'en': 'Call',
    },
    'sb1bhyx4': {
      'fr': 'Message',
      'ar': 'رسالة',
      'en': 'Message',
    },
    's5b80004': {
      'fr': 'Favoris',
      'ar': 'إضافة إلى المفضلة',
      'en': 'Add to favorites',
    },
    'h893p8kk': {
      'fr': 'Evaluer le chauffeur',
      'ar': 'قيم السائق',
      'en': 'Rate the driver',
    },
    '6888fvrr': {
      'fr': 'Evaluer',
      'ar': 'تقييم',
      'en': 'Rate',
    },
  },
  // types
  {
    '3x2c0gvh': {
      'fr': 'Enregistrer',
      'ar': 'للتسجيل',
      'en': 'Save',
    },
  },
  // ville
  {
    'khkv20b3': {
      'fr': 'Entrer la ville',
      'ar': 'أدخل المدينة',
      'en': 'enter the city',
    },
    'umu2h9bl': {
      'fr': 'Enregistrer',
      'ar': 'للتسجيل',
      'en': 'Save',
    },
  },
  // mapsoptions
  {
    'd9jbfxmp': {
      'fr': 'Partager votre localisation',
      'ar': 'شارك موقعك',
      'en': 'Share your location',
    },
  },
  // locationupdate
  {
    '7dbjgx27': {
      'fr': 'Partager votre localisation',
      'ar': 'شارك موقعك',
      'en': 'Share your location',
    },
  },
  // photoprofilchange
  {
    '2qrqa89j': {
      'fr': 'Changer votre  Photo',
      'ar': 'غير صورتك',
      'en': 'Change your Photo',
    },
    'wi5zm2mv': {
      'fr': 'Télécharger',
      'ar': 'تحميل',
      'en': 'Upload',
    },
    'tfo5eepi': {
      'fr': 'Sauvegarder',
      'ar': 'حفاظ ',
      'en': 'Sve',
    },
  },
  // photodecamion
  {
    'ge487x8l': {
      'fr': 'Changer la  photo de camion',
      'ar': 'تغيير صورة الشاحنة',
      'en': 'Change Truck Photo',
    },
    'xoj9fe3z': {
      'fr': 'Télécharger ',
      'ar': 'تحميل',
      'en': 'Upload',
    },
    'wz6jm72x': {
      'fr': 'Sauvegarder',
      'ar': 'حفاظ ',
      'en': 'Save',
    },
  },
  // termsetconditions
  {
    'jvbp1ft7': {
      'fr': 'termes et conditions',
      'ar': 'الأحكام والشروط',
      'en': 'terms and conditions',
    },
    '67wog2t6': {
      'fr':
          'En téléchargeant ou en utilisant l\'application, ces conditions s\'appliqueront automatiquement à vous - vous devez donc vous assurer de les lire attentivement avant d\'utiliser l\'application. Vous n\'êtes pas autorisé à copier ou modifier l\'application, toute partie de l\'application ou nos marques de commerce de quelque manière que ce soit. Vous n\'êtes pas autorisé à tenter d\'extraire le code source de l\'application, et vous ne devez pas non plus essayer de traduire l\'application dans d\'autres langues ou de créer des versions dérivées. L\'application elle-même, ainsi que toutes les marques, droits d\'auteur, droits de base de données et autres droits de propriété intellectuelle qui s\'y rapportent, appartiennent toujours à les propriétaires de l\'application.\nLes propriétaires s\'engagent à rendre l\'application aussi utile et efficace que possible. Pour cette raison, nous nous réservons le droit d\'apporter des modifications à l\'Application ou de facturer des frais pour ses services à tout moment et pour quelque raison que ce soit. Nous ne vous facturerons jamais l\'application ou ses services sans expliquer ce que vous payez.\nL\'application Courti stocke et traite les données personnelles que vous nous avez fournies, pour fournir notre Service. Il est de votre responsabilité de protéger votre téléphone et l\'accès à l\'application. Nous vous recommandons donc de ne pas jailbreaker ou rooter votre téléphone, qui est le processus de suppression des restrictions et limitations logicielles imposées par le système d\'exploitation officiel de votre appareil. Cela pourrait rendre votre téléphone vulnérable aux logiciels malveillants/virus/programmes malveillants, compromettre les fonctions de sécurité de votre téléphone et cela pourrait signifier que l\'application Courti ne fonctionnera pas correctement ou pas du tout.\nL\'application utilise des services tiers qui déclarent leurs termes et conditions.\nLien vers les conditions générales des fournisseurs de services tiers utilisés par l\'application :\n•\tGoogle Play Services\n•\tAdMob\n•\tGoogle Analytics for Firebase\n•\tFirebase Crashlytics\n\n\nVous devez savoir qu\'il y a certaines choses dont les propriétaires ne seront pas responsables. Certaines fonctionnalités de l\'application nécessitent que l\'application dispose d\'une connexion Internet active. La connexion peut être Wi-Fi ou fournie par votre fournisseur de réseau mobile, mais les propriétaires ne peuvent pas assumer la responsabilité du fait que l\'application ne fonctionne pas à pleine fonctionnalité si vous n\'avez pas accès au Wi-Fi et qu\'il ne vous reste plus de données.\nSi vous utilisez l\'application en dehors d\'une zone avec Wi-Fi, n\'oubliez pas que les termes de l\'accord avec votre fournisseur de réseau mobile s\'appliqueront toujours. Par conséquent, votre opérateur de téléphonie mobile peut vous facturer le coût des données pendant la durée de la connexion lors de l\'accès à l\'application, ou d\'autres frais tiers. En utilisant l\'application, vous acceptez la responsabilité de ces frais, y compris les frais de données en itinérance si vous utilisez l\'application en dehors de votre territoire d\'origine (c\'est-à-dire votre région ou votre pays) sans désactiver l\'itinérance des données. Si vous n\'êtes pas le payeur de la facture de l\'appareil sur lequel vous utilisez l\'application, sachez que nous supposons que vous avez reçu l\'autorisation du payeur de la facture pour utiliser l\'application.\nDans le même ordre d\'idées, les propriétaires ne peuvent pas toujours assumer la responsabilité de la façon dont vous utilisez l\'application, c\'est-à-dire que vous devez vous assurer que votre appareil reste chargé - s\'il est à court de batterie et que vous ne pouvez pas l\'allumer pour bénéficier du service.\nEn ce qui concerne la responsabilité du propriétaire pour votre utilisation de l\'application, lorsque vous utilisez l\'application, il est important de garder à l\'esprit que même si nous nous efforçons de nous assurer qu\'elle est mise à jour et correcte à tout moment, nous comptons sur des tiers pour fournir informations à nous afin que nous puissions les mettre à votre disposition. les propriétaires n\'acceptent aucune responsabilité pour toute perte, directe ou indirecte, que vous subissez en vous fiant entièrement à cette fonctionnalité de l\'application.\nÀ un moment donné, nous souhaiterons peut-être mettre à jour l\'application. L\'application est actuellement disponible sur Android - les exigences pour le système (et pour tous les systèmes supplémentaires auxquels nous décidons d\'étendre la disponibilité de l\'application) peuvent changer, et vous devrez télécharger les mises à jour si vous souhaitez continuer à utiliser l\'application . le propriétaire ne promet pas qu\'il mettra toujours à jour l\'application afin qu\'elle soit pertinente pour vous et/ou fonctionne avec la version Android que vous avez installée sur votre appareil. Cependant, vous vous engagez à toujours accepter les mises à jour de l\'application lorsqu\'elles vous sont proposées. Nous pouvons également souhaiter cesser de fournir l\'application et mettre fin à son utilisation à tout moment sans préavis de résiliation. Sauf indication contraire de notre part, en cas de résiliation, (a) les droits et licences qui vous sont accordés dans les présentes conditions prendront fin ; (b) vous devez cesser d\'utiliser l\'application et (si nécessaire) la supprimer de votre appareil.\nModifications de ces termes et conditions\nJe peux mettre à jour nos Termes et Conditions de temps à autre. Ainsi, il vous est conseillé de consulter cette page périodiquement pour tout changement. Je vous informerai de tout changement en publiant les nouvelles conditions générales sur cette page.\nCes termes et conditions sont en vigueur à compter du 2022-07-30\nNous contacter\nSi vous avez des questions ou des suggestions concernant mes Termes et Conditions, n\'hésitez pas à nous contacter à mounirfettouh090@gmail.com.\n',
      'ar':
          'عن طريق تنزيل التطبيق أو استخدامه ، ستنطبق عليك هذه الشروط تلقائيًا - لذا يجب عليك التأكد من قراءتها بعناية قبل استخدام التطبيق. لا يجوز لك نسخ أو تعديل التطبيق أو أي جزء منه أو علاماتنا التجارية بأي شكل من الأشكال. لا يجوز لك محاولة استخراج الكود المصدري للتطبيق ، ولا يجوز لك محاولة ترجمة التطبيق إلى لغات أخرى أو إنشاء إصدارات مشتقة. التطبيق نفسه وجميع العلامات التجارية وحقوق التأليف والنشر وحقوق قاعدة البيانات وحقوق الملكية الفكرية الأخرى المتعلقة به ، لا تزال مملوكة لأصحاب التطبيق. يلتزم المالكون بجعل التطبيق مفيدًا وفعالًا قدر الإمكان. لهذا السبب ، نحتفظ بالحق في إجراء تغييرات على التطبيق أو فرض رسوم مقابل خدماته في أي وقت ولأي سبب. لن نفرض عليك أي رسوم مقابل التطبيق أو خدماته دون توضيح ما تدفعه مقابل ذلك. يقوم تطبيق Courti بتخزين ومعالجة البيانات الشخصية التي تزودنا بها لتقديم خدماتنا. تقع على عاتقك مسؤولية حماية هاتفك والوصول إلى التطبيق. لذلك نوصيك بعدم كسر الحماية أو عمل روت لهاتفك ، وهي عملية إزالة قيود البرامج والقيود التي يفرضها نظام التشغيل الرسمي لجهازك. قد يجعل هذا هاتفك عرضة للبرامج الضارة / الفيروسات / البرامج الضارة ، ويهدد ميزات أمان هاتفك وقد يعني أن تطبيق Courti لن يعمل بشكل صحيح أو على الإطلاق. يستخدم التطبيق خدمات الجهات الخارجية التي تعلن عن الشروط والأحكام الخاصة بها. رابط لشروط وأحكام مزودي خدمة الطرف الثالث الذين يستخدمهم التطبيق: • خدمات Google Play • AdMob • Google Analytics for Firebase • Firebase Crashlytics يجب أن تعلم أن هناك بعض الأشياء لن يكون المالكون مسؤولين عنها. تتطلب بعض ميزات التطبيق أن يكون للتطبيق اتصال إنترنت نشط. يمكن أن يكون الاتصال عبر Wi-Fi أو مقدمًا من مزود شبكة الهاتف المحمول الخاص بك ، ولكن لا يمكن للمالكين تحمل مسؤولية التطبيق الذي لا يعمل بكامل وظائفه إذا لم يكن لديك وصول إلى Wi-Fi و &quot;لم يتبق لديك بيانات. إذا كنت تستخدم التطبيق خارج منطقة مزودة بشبكة Wi-Fi ، فتذكر أن شروط الاتفاقية مع مزود شبكة الهاتف المحمول الخاص بك ستظل سارية. لذلك ، قد يفرض عليك مشغل الهاتف المحمول تكلفة البيانات طوال مدة الاتصال عند الوصول إلى التطبيق ، أو رسوم الطرف الثالث الأخرى. باستخدام التطبيق ، فإنك تقبل المسؤولية عن هذه الرسوم ، بما في ذلك رسوم تجوال البيانات إذا كنت تستخدم التطبيق خارج إقليمك الأصلي (أي منطقتك أو بلدك) دون تعطيل تجوال البيانات. إذا لم تكن دافع الفاتورة للجهاز الذي تستخدم التطبيق عليه ، فيرجى العلم أننا نفترض أنك قد تلقيت إذنًا من دافع الفاتورة لاستخدام التطبيق. على نفس المنوال ، لا يمكن للمالكين دائمًا تحمل المسؤولية عن كيفية استخدامك للتطبيق ، أي أنك تحتاج إلى التأكد من بقاء جهازك مشحونًا - إذا كانت البطارية تنفد ولا يمكنك تشغيله لتلقي الخدمة. فيما يتعلق بمسؤولية المالك عن استخدامك للتطبيق ، عند استخدام التطبيق ، من المهم أن تضع في اعتبارك أنه بينما نبذل قصارى جهدنا لضمان تحديثه وصحته في جميع الأوقات ، فإننا نعتمد على الجهات الخارجية من أجل تزويدنا بالمعلومات حتى نتمكن من إتاحتها لك. لا يتحمل المالكون أي مسؤولية عن أي خسارة ، مباشرة أو غير مباشرة ، تتكبدها من خلال الاعتماد كليًا على وظيفة التطبيق هذه. في مرحلة ما ، قد نرغب في تحديث التطبيق. التطبيق متاح حاليًا على نظام Android - قد تتغير متطلبات النظام (وأي أنظمة إضافية نقرر تمديد توفر التطبيق عليها) ، وستحتاج إلى تنزيل التحديثات إذا كنت ترغب في الاستمرار في استخدام التطبيق. لا يعد المالك بأنه سيقوم دائمًا بتحديث التطبيق بحيث يكون مناسبًا لك و / أو يعمل مع إصدار Android الذي قمت بتثبيته على جهازك. ومع ذلك ، فإنك توافق على قبول تحديثات التطبيق دائمًا عندما يتم عرضها عليك. قد نرغب أيضًا في التوقف عن تقديم التطبيق وإنهاء استخدامه في أي وقت دون إشعار بالإنهاء. ما لم ينص على خلاف ذلك من قبلنا ، عند الإنهاء ، (أ) تنتهي الحقوق والتراخيص الممنوحة لك في هذه الشروط ؛ (ب) يجب عليك التوقف عن استخدام التطبيق و (إذا لزم الأمر) حذفه من جهازك. التغييرات على هذه الشروط والأحكام قد أقوم بتحديث الشروط والأحكام الخاصة بنا من وقت لآخر. وبالتالي ، يُنصح بمراجعة هذه الصفحة بشكل دوري لمعرفة أي تغييرات. سأخطرك بأي تغييرات عن طريق نشر الشروط والأحكام الجديدة على هذه الصفحة. تسري هذه الشروط والأحكام اعتبارًا من 2022-07-30 اتصل بنا إذا كانت لديك أي أسئلة أو اقتراحات بخصوص الشروط والأحكام الخاصة بي ، فيرجى عدم التردد في الاتصال بنا على mounirfettouh090@gmail.com.',
      'en':
          'By downloading or using the App, these Terms will automatically apply to you - so you should ensure you read them carefully before using the App. You may not copy or modify the app, any part of the app, or our trademarks in any way. You may not attempt to extract the source code of the application, nor may you attempt to translate the application into other languages or create derivative versions. The app itself, and all trademarks, copyrights, database rights, and other intellectual property rights related to it, still belong to the owners of the app. The owners are committed to making the app as useful and efficient as possible. For this reason, we reserve the right to make changes to the Application or charge fees for its services at any time and for any reason. We will never charge you for the app or its services without explaining what you are paying for. The Courti app stores and processes the personal data you provide to us, to provide our Service. It is your responsibility to protect your phone and access to the application. We therefore recommend that you do not jailbreak or root your phone, which is the process of removing the software restrictions and limitations imposed by the official operating system of your device. This could make your phone vulnerable to malware/viruses/malware, compromise your phone&#39;s security features and it could mean the Courti app won&#39;t work properly or at all. The application uses third-party services that declare their terms and conditions. Link to terms and conditions of third party service providers used by the app: • Google Play Services • AdMob • Google Analytics for Firebase • Firebase Crashlytics You should know that there are some things the owners will not be responsible for. Some app features require the app to have an active internet connection. The connection can be Wi-Fi or provided by your mobile network provider, but the owners cannot take responsibility for the application not working at full functionality if you do not have access to Wi-Fi and &#39;you have no data left. If you use the app outside of an area with Wi-Fi, remember that the terms of the agreement with your mobile network provider will still apply. Therefore, your mobile operator may charge you the cost of data for the duration of the connection when accessing the application, or other third-party charges. By using the app, you accept responsibility for these charges, including data roaming charges if you use the app outside of your home territory (i.e. your region or country) without disabling data roaming. If you are not the bill payer for the device on which you are using the app, please be aware that we assume that you have received permission from the bill payer to use the app. Along the same lines, owners can&#39;t always take responsibility for how you use the app, i.e. you need to make sure your device stays charged - if it&#39;s at running out of battery and you cannot turn it on to receive service. In relation to the owner&#39;s liability for your use of the app, when using the app it is important to keep in mind that while we make every effort to ensure that it is up to date and correct at all times, we rely on third parties to provide information to us so that we can make it available to you. the owners accept no responsibility for any loss, direct or indirect, that you incur by relying entirely on this functionality of the app. At some point, we may want to update the app. The app is currently available on Android - system requirements (and any additional systems to which we decide to extend the app&#39;s availability) may change, and you will need to download updates if you wish to continue to use the app. the owner does not promise that they will always update the app so that it is relevant to you and/or works with the Android version you have installed on your device. However, you agree to always accept updates to the application when they are offered to you. We may also wish to cease providing the Application and terminate its use at any time without notice of termination. Unless otherwise specified by us, upon termination, (a) the rights and licenses granted to you in these Terms will terminate; (b) you must stop using the App and (if necessary) delete it from your device. Changes to these Terms and Conditions I may update our Terms and Conditions from time to time. Thus, you are advised to check this page periodically for any changes. I will notify you of any changes by posting the new terms and conditions on this page. These terms and conditions are effective as of 2022-07-30 Contact Us If you have any questions or suggestions regarding my Terms and Conditions, please do not hesitate to contact us at mounirfettouh090@gmail.com.',
    },
  },
  // listempty
  {
    'cncl5pl8': {
      'fr': 'aucun chauffeur ajouté',
      'ar': 'لم يضاف سائق',
      'en': 'no driver added',
    },
  },
  // Miscellaneous
  {
    'q2ejjrnj': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    '9cc0lwk8': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'x65nj4ik': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'nt8sq592': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    '38l4nao9': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'fy0484vw': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    '073583tx': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'vhvqojne': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'utxz4rdo': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'ralozgal': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'o471q6ap': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    '1f7f5npw': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'txcs3sdt': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    '6702s6ye': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    '79a9wwbo': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'gedtp091': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'o3b2pk71': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'w24robum': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    '5okhcfnf': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'zfvmrkdx': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    'n0rqhyo6': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    '2fck9iyg': {
      'fr': '',
      'ar': '',
      'en': '',
    },
    '79oqv3ub': {
      'fr': '',
      'ar': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
