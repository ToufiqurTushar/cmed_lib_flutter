import 'dart:collection';
import 'dart:io';
import 'package:cmed_lib_flutter/common/common_key.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'package:get_storage/get_storage.dart';
import 'package:url_launcher/url_launcher.dart';

enum PlatformNameEnum { ANDROID, IOS}
class Utils{

  static const String CMED_PHONE_NUMBER = "+8801742925686";
  static const String CMED_LATITUDE = "23.778878";
  static const String CMED_LONGITUDE = "90.394345";

  static String? getPlatformName() {
    if(Platform.isAndroid) {
      return PlatformNameEnum.ANDROID.name;
    } else if(Platform.isIOS) {
      return PlatformNameEnum.IOS.name;
    } else {
      return null;
    }
  }

  static String? getDateBanglaFromEnglish(String? date) {
    return date?.trMonthShort??date;
  }
  //
  static String getDigitBanglaFromEnglish(String? number) {
    return number?.trDigits??number??"";
  }

  static String convertToLocalizedResult(String text) {
    return text.tr;
  }

  static String convertToLocalizedUnit(String text) {
    return text.tr;
  }


  static double getInchFromCentimeter(double? centimeter){
    if(centimeter == null)return  0;
    return (centimeter/2.54).remainder(12);
  }

  static double getCentimeterFromInch(double? inch){
    if(inch == null)return  0;
    return (inch*2.54);
  }

  static double getCentimeterFromFeetInch(double? feet, double? inch){
    feet ??= 0;
    inch ??= 0;

    return (feet*12+inch)*2.54;
  }
  static int getFeetFromCentimeter(double? centimeter){
    if(centimeter == null)return  0;
    return (centimeter~/30.48);
  }

  static double getKgFromLb(double? lb){
    if(lb == null)return  0;
    return lb / 2.205;
  }

  static bool notNullOrEmpty(String? data){
    if(data == null) return false;
    if(data.trim().isNotEmpty) return true;
    return false;
  }

  static bool isLocaleEn() {
    return Get.locale == null || Get.locale.toString() == 'en_US';
  }

  static String fontFamily() {
    return isLocaleBn()? 'kalpurush': 'Roboto';
  }

  static bool isLocaleBn() {
    return Get.locale.toString() == 'bn_BD';
  }

  static bool isLocaleKn() {
    return Get.locale.toString() == 'kn_IN';
  }

  static String getCommaSeperatedValue(List<String?> listOfString) {
    final nonEmptyParts = listOfString.where((e) => e != null && e.trim().isNotEmpty).toList();
    return nonEmptyParts.join(', ');
  }

  static dynamic tr(dynamic en,{dynamic bn, dynamic kn}) {
    if (isLocaleBn() && bn != null) {
      return bn;
    } else if (isLocaleKn() && kn != null) {
      return kn;
    } else {
      if(en is String) {
        return en.tr;
      }
      return en;
    }
  }

  static String getDefaultProfileAsset(int? gender) {
    if(gender == 1) {
      return "assets/images/ic_male.svg";
    } else if(gender == 2) {
      return "assets/images/ic_female.svg";
    } else if(gender == 3) {
      return "assets/images/ic_transgender.svg";
    }
    return "assets/images/ic_agent.svg";
  }

  static bool isLoggedIn() {
    return GetStorage().read(CommonKey.isLoggedIn)??false;
  }

  static void popUntilOrPushIfNotFound({required String routeName}) {
    if (Get.currentRoute != routeName) {
      bool found = false;

      // Check if routeName exists in the current navigation stack
      Get.until((route) {
        if (route.settings.name == routeName) {
          found = true;
          return true; // stop popping when found
        }
        return false; //popping continue
      });

      // If routeName was not found, push it
      if (!found) {
        Get.offNamedUntil(routeName, (route) => false);
      }
    }
  }
  static  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launch(launchUri.toString());
  }

}
extension IterableExtension<T> on Iterable<T> {
  Iterable<T> distinctBy(Object Function(T e) getCompareValue) {
    var result = <T>[];
    for (var element in this) {
      if (!result.any((x) => getCompareValue(x) == getCompareValue(element))) {
        result.add(element);
      }
    }
    return result;
  }

  Iterable<T> sortedBy(Comparable key(T e)) =>
      toList()..sort((a, b) => key(a).compareTo(key(b)));
}

extension StringExtension on String {
  String? nullIfEmpty() => this.isNotEmpty ? this : null;
  //String trDigit() => Get.locale.toString() == 'bn_BD' ? Utils.getDigitBanglaFromEnglish(this)??"" : this;
  String trDigit() => this;
  String trDate() => Utils.isLocaleBn() ? Utils.getDateBanglaFromEnglish(this)??"" : this;
  String trAmount() => Utils.isLocaleBn() ? Utils.getDigitBanglaFromEnglish(this)??"" : this;
  String trUnit() => Utils.isLocaleBn() ? Utils.convertToLocalizedUnit(this) : this;
  String trimIfSpace() {
    if (length == 0) {
      return "";
    }
    if (this[0] == " ") {
      return this.trim();
    }

    return this;
  }

  String trimIfZero() {
    if (length == 0) {
      return "";
    }
    if (length > 1 && this[0] == "0") {
      return this.replaceRange(0, 1, '');
    }

    return this;
  }

  List<String> splitByLength(int length) =>
      [substring(0, length), substring(length)];
  String toCapitalized() =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';
  String toTitleCase() => replaceAll(RegExp(' +'), ' ')
      .split(' ')
      .map((str) => str.toCapitalized())
      .join(' ');

  toColor() {
    var hexColor = replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    if (hexColor.length == 8) {
      return Color(int.parse("0x$hexColor"));
    }
  }

}

extension NullableColorStringExtension on String? {
  int toColorInt({int fallback = 0xFF000000}) {
    final value = this;
    if (value == null || value.isEmpty) return fallback;

    final hex = value.replaceAll('#', '').trim();
    final fullHex = hex.length == 6 ? 'FF$hex' : hex;

    return int.tryParse(fullHex, radix: 16) ?? fallback;
  }
}

extension IntExtension on int {
  int? nullIfZero() => this == 0 ? null : this;
}

extension DoubleExtension on double {
  String toTwoDecimalDigit() =>
      this.toStringAsFixed(this.truncateToDouble() == this ? 0 : 2);

  double toTwoDecimal() => double.parse(this.toStringAsFixed(this.truncateToDouble() == this ? 0 : 2));

}

extension BoolExtension on bool? {
  bool get isNullOrEmpty => this == null || (this.isBlank??true);
}



extension IndexedIterable<E> on Iterable<E> {
  Iterable<T> mapIndexed<T>(T Function(E e, int i) f) {
    var i = 0;
    return map((e) => f(e, i++));
  }
}

List<T> addUnique<T>(List<T> originalList, T newItem) {
  if (!originalList.contains(newItem)) {
    originalList.add(newItem);
  }
  return originalList;
}

FormFieldValidator<Object?> ValidationWrapper(FormFieldValidator<Object?> validator, {bool? isRequired, bool? isAapplyValidation}) {
  return (value) {
    if (!(isAapplyValidation ?? true)) {
      return null;
    }
    final isEmpty = value == null || value.toString().trim().isEmpty;

    if (isEmpty) {
      return (isRequired ?? false) ? validator(value) : null;
    }
    return validator(value);
  };
}


extension LocalizedNumber on Object {
  String get trDigits {
    final langCode = Get.locale?.languageCode ?? 'en';
    String input = toString();

    const Map<String, List<String>> digitMaps = {
      'en': ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'], // English
      'te': ['౦', '౧', '౨', '౩', '౪', '౫', '౬', '౭', '౮', '౯'], // Telugu (te_IN)
      'or': ['୦', '୧', '୨', '୩', '୪', '୫', '୬', '୭', '୮', '୯'], // Odia (or_IN)
      'hi': ['०', '१', '२', '३', '४', '५', '६', '७', '८', '९'], // Hindi (hi_IN)
      'ta': ['௦', '௧', '௨', '௩', '௪', '௫', '௬', '௭', '௮', '௯'], // Tamil (ta_IN)
      'bn': ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'], // Bengali (bn_BD)
      'ar': ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'], // Arabic (ar_SA)
      'ur': ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'], // Urdu (ur_PK)
    };

    final targetDigits = digitMaps[langCode];
    if (targetDigits == null || langCode == 'en') return input;

    const englishDigits = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    for (int i = 0; i < 10; i++) {
      input = input.replaceAll(englishDigits[i], targetDigits[i]);
    }
    return input;
  }

  /// Translates English full/short month names (or 1-12 month numbers) to
  /// the current locale's full month name.
  String get trMonth => _translateMonth(short: false);

  /// Translates English full/short month names (or 1-12 month numbers) to
  /// the current locale's 3-letter / abbreviated month name.
  String get trMonthShort => _translateMonth(short: true);

  String _translateMonth({required bool short}) {
    final langCode = Get.locale?.languageCode ?? 'en';
    final input = toString();

    const fullMonths = <String, List<String>>{
      'en': ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'],
      'te': ['జనవరి', 'ఫిబ్రవరి', 'మార్చి', 'ఏప్రిల్', 'మే', 'జూన్', 'జులై', 'ఆగస్టు', 'సెప్టెంబర్', 'అక్టోబర్', 'నవంబర్', 'డిసెంబర్'],
      'or': ['ଜାନୁଆରୀ', 'ଫେବୃଆରୀ', 'ମାର୍ଚ୍ଚ', 'ଏପ୍ରିଲ୍', 'ମେ', 'ଜୁନ୍', 'ଜୁଲାଇ', 'ଅଗଷ୍ଟ', 'ସେପ୍ଟେମ୍ବର', 'ଅକ୍ଟୋବର', 'ନଭେମ୍ବର', 'ଡିସେମ୍ବର'],
      'hi': ['जनवरी', 'फ़रवरी', 'मार्च', 'अप्रैल', 'मई', 'जून', 'जुलाई', 'अगस्त', 'सितंबर', 'अक्टूबर', 'नवंबर', 'दिसंबर'],
      'ta': ['ஜனவரி', 'பிப்ரவரி', 'மார்ச்', 'ஏப்ரல்', 'மே', 'ஜூன்', 'ஜூலை', 'ஆகஸ்ட்', 'செப்டம்பர்', 'அக்டோபர்', 'நவம்பர்', 'டிசம்பர்'],
      'bn': ['জানুয়ারি', 'ফেব্রুয়ারি', 'মার্চ', 'এপ্রিল', 'মে', 'জুন', 'জুলাই', 'আগস্ট', 'সেপ্টেম্বর', 'অক্টোবর', 'নভেম্বর', 'ডিসেম্বর'],
      'ar': ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', 'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'],
      'ur': ['جنوری', 'فروری', 'مارچ', 'اپریل', 'مئی', 'جون', 'جولائی', 'اگست', 'ستمبر', 'اکتوبر', 'نومبر', 'دسمبر'],
      'kn': ['ಜನವರಿ', 'ಫೆಬ್ರವರಿ', 'ಮಾರ್ಚ್', 'ಏಪ್ರಿಲ್', 'ಮೇ', 'ಜೂನ್', 'ಜುಲೈ', 'ಆಗಸ್ಟ್', 'ಸೆಪ್ಟೆಂಬರ್', 'ಅಕ್ಟೋಬರ್', 'ನವೆಂಬರ್', 'ಡಿಸೆಂಬರ್'],
    };

    const shortMonths = <String, List<String>>{
      'en': ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
      'te': ['జన.', 'ఫిబ్ర.', 'మార్చి', 'ఏప్రి.', 'మే', 'జూన్', 'జులై', 'ఆగ.', 'సెప్టెం.', 'అక్టో.', 'నవం.', 'డిసెం.'],
      'or': ['ଜାନୁ.', 'ଫେବୃ.', 'ମାର୍ଚ୍ଚ', 'ଏପ୍ରି.', 'ମେ', 'ଜୁନ୍', 'ଜୁଲ.', 'ଅଗ.', 'ସେପ୍ଟେ.', 'ଅକ୍ଟୋ.', 'ନଭେ.', 'ଡିସେ.'],
      'hi': ['जन.', 'फ़र.', 'मार्च', 'अप्रै.', 'मई', 'जून', 'जुल.', 'अग.', 'सित.', 'अक्टू.', 'नव.', 'दिस.'],
      'ta': ['ஜன.', 'பிப்.', 'மார்.', 'ஏப்.', 'மே', 'ஜூன்', 'ஜூலை', 'ஆக.', 'செப்.', 'அக்.', 'நவ.', 'டிச.'],
      'bn': ['জানু.', 'ফেব্রু.', 'মার্চ', 'এপ্রি.', 'মে', 'জুন', 'জুলা.', 'আগস্.', 'সেপ্টে.', 'অক্টো.', 'নভে.', 'ডিসে.'],
      'ar': ['ينا', 'فبر', 'مار', 'أبر', 'ماي', 'يون', 'يول', 'أغس', 'سبت', 'أكت', 'نوف', 'ديس'],
      'ur': ['جنو', 'فرو', 'مار', 'اپر', 'مئی', 'جون', 'جول', 'اگس', 'ستم', 'اکت', 'نوم', 'دسم'],
      'kn': ['ಜನ.', 'ಫೆಬ್ರ.', 'ಮಾರ್ಚ್', 'ಏಪ್ರಿ.', 'ಮೇ', 'ಜೂನ್', 'ಜುಲೈ', 'ಆಗ.', 'ಸೆಪ್ಟೆಂ.', 'ಅಕ್ಟೋ.', 'ನವೆಂ.', 'ಡಿಸೆಂ.'],
    };

    final targetList = (short ? shortMonths[langCode] : fullMonths[langCode]) ??
        (short ? shortMonths['en']! : fullMonths['en']!);

    final numericMonth = int.tryParse(input.trim());
    if (numericMonth != null && numericMonth >= 1 && numericMonth <= 12) {
      return targetList[numericMonth - 1];
    }

    const enFull = [
      'january', 'february', 'march', 'april', 'may', 'june',
      'july', 'august', 'september', 'october', 'november', 'december',
    ];
    const enShort = [
      'jan', 'feb', 'mar', 'apr', 'may', 'jun',
      'jul', 'aug', 'sep', 'oct', 'nov', 'dec',
    ];

    final monthPattern = RegExp(
      r'\b(january|february|march|april|may|june|july|august|september|october|november|december|jan|feb|mar|apr|jun|jul|aug|sep|oct|nov|dec)\b',
      caseSensitive: false,
    );

    return input.replaceAllMapped(monthPattern, (match) {
      final token = match.group(0)!.toLowerCase();
      int index = enFull.indexOf(token);
      if (index == -1) {
        index = enShort.indexOf(token);
      }
      return index != -1 ? targetList[index] : match.group(0)!;
    });
  }
}

extension MapNullCleaner on Map<String, dynamic> {
  //formMap.removeWhere((key, value) => value == null);
  Map<String, dynamic> removeNulls() {
    final result = <String, dynamic>{};
    forEach((key, value) {
      if (value is Map<String, dynamic>) {
        result[key] = value.removeNulls();
      } else if (value != null) {
        result[key] = value;
      }
    });
    return result;
  }
  // final payload = <String, dynamic>{
  //   'title': 'Survey',
  //   'description': null,
  //   'meta': {
  //     'version': 1,
  //     'author': null,
  //   },
  // };
  //
  // final cleaned = payload.removeNulls();
}