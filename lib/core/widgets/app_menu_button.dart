import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import '../debug/debug_switch.dart';

/// Overflow menu: switch language and, in debug builds only, make the next
/// load or save fail. easy_localization saves the chosen language.
class AppMenuButton extends ConsumerWidget {
  const AppMenuButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBangla = context.locale == AppConstants.bangla;
    final debugSwitch = ref.watch(debugSwitchProvider);

    return PopupMenuButton<void>(
      itemBuilder: (_) => [
        PopupMenuItem(
          onTap: () => context.setLocale(
            isBangla ? AppConstants.english : AppConstants.bangla,
          ),
          child: Text(context.tr('language.switch_label')),
        ),
        if (kDebugMode) ...[
          const PopupMenuDivider(),
          PopupMenuItem(
            onTap: debugSwitch.failNextLoad,
            child: Text(context.tr('debug.fail_next_load')),
          ),
          PopupMenuItem(
            onTap: debugSwitch.failNextSave,
            child: Text(context.tr('debug.fail_next_save')),
          ),
        ],
      ],
    );
  }
}
