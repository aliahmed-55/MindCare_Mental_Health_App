// ════════════════════════════════════════════════════════════
//  lib/translations/app_translations.dart
//  Registers English and Urdu translation maps with GetX.
//  Usage:  'key'.tr  anywhere in the app.
// ════════════════════════════════════════════════════════════

import 'package:get/get.dart';
import 'en_US.dart';
import 'ur_PK.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {'en_US': enUS, 'ur_PK': urPK};
}
