import 'package:flutter/material.dart';

import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../enums/app_error.dart';
import '../enums/language.dart';
import 'app_translations.dart';

class TranslationRepository {
  final SharedPreferences sharedPreferences;

  TranslationRepository({required this.sharedPreferences});

  final _languageKey = "languageKey";

  Future<AppTranslations> getTranslation() async {
    return AppTranslations();
  }

  Future<Language> getCurrentLanguage() async {
    final lang = sharedPreferences.getString(_languageKey);

    if (lang == Language.bangla.name) {
      return Language.bangla;
    } else {
      return Language.english;
    }
  }

  Future<Either<AppError, Unit>> setCurrentLanguage(Language language) async {
    try {
      if (language == Language.bangla) {
        Get.updateLocale(const Locale("bn_BD"));
      } else {
        Get.updateLocale(const Locale("en_US"));
      }
      await sharedPreferences.setString(_languageKey, language.name);

      return right(unit);
    } catch (e) {
      return left( AppError.unknownError);
    }
  }

  static String? getLocaleCode() {
    return Get.locale?.languageCode;
  }

  static bool isBangla() {
    return Get.locale?.languageCode == bnBd;
  }

  static const enUs = 'en_US';
  static const bnBd = 'bn_BD';
}
