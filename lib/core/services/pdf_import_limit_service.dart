import 'package:hive/hive.dart';

class PdfImportLimitService {
  static const String _boxName = 'settings_box';
  static const String _importCountKey = 'pdf_import_count';
  static const String _importMonthKey = 'pdf_import_month';

  static Future<int> getCurrentMonthImportCount() async {
    final box = Hive.box(_boxName);
    final currentMonth = DateTime.now().month;
    final savedMonth = box.get(_importMonthKey);

    if (savedMonth != currentMonth) {
      return 0;
    }

    return box.get(_importCountKey, defaultValue: 0);
  }

  static Future<void> incrementImportCount() async {
    final box = Hive.box(_boxName);
    final currentMonth = DateTime.now().month;
    final savedMonth = box.get(_importMonthKey);

    if (savedMonth != currentMonth) {
      await box.put(_importMonthKey, currentMonth);
      await box.put(_importCountKey, 1);
    } else {
      final currentCount = box.get(_importCountKey, defaultValue: 0);
      await box.put(_importCountKey, currentCount + 1);
    }
  }

  static Future<bool> canImport() async {
    final count = await getCurrentMonthImportCount();
    // This will be checked against AppConfig.maxFreePdfImportsPerMonth in the UI
    return true;
  }

  static Future<void> resetImportCount() async {
    final box = Hive.box(_boxName);
    await box.delete(_importCountKey);
    await box.delete(_importMonthKey);
  }
}