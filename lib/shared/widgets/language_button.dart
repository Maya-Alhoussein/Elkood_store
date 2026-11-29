import 'package:elkood_store/common_imports.dart';

import '../../core/localization/language_service.dart';

/// Toggles between English and Arabic.
class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    final service = Get.find<LanguageService>();
    return TextButton.icon(
      style: TextButton.styleFrom(foregroundColor: color),
      onPressed: service.toggle,
      icon: const Icon(Icons.translate_rounded, size: 18),
      label: Obx(() => Text(service.isArabic ? 'English' : 'العربية')),
    );
  }
}
