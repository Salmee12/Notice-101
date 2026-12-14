import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/widgets/language_toggle_button.dart';

/// The single notices screen.
///
/// Phase 1 shell: header only. The list, filters and states arrive in
/// Phase 5.
class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('notices.title')),
        actions: const [LanguageToggleButton()],
      ),
      body: const SizedBox.shrink(),
    );
  }
}
