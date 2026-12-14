import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

/// Switches between English and Bangla. The chosen language is saved by
/// easy_localization, so it survives an app restart.
class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isBangla = context.locale == AppConstants.bangla;

    return Tooltip(
      message: context.tr('language.switch_tooltip'),
      child: TextButton(
        onPressed: () => context.setLocale(
          isBangla ? AppConstants.english : AppConstants.bangla,
        ),
        child: Text(context.tr('language.switch_label')),
      ),
    );
  }
}
