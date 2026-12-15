import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/notices_providers.dart';

/// Number of unread notices; hidden at zero.
class UnreadBadge extends ConsumerWidget {
  const UnreadBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(unreadCountProvider);
    if (count == 0) return const SizedBox.shrink();

    final scheme = Theme.of(context).colorScheme;
    final format = NumberFormat.decimalPattern(context.locale.languageCode);

    return Semantics(
      label: context.plural('notices.unread_count', count, format: format),
      excludeSemantics: true,
      child: Badge(
        backgroundColor: scheme.primary,
        textColor: scheme.onPrimary,
        label: Text(format.format(count)),
      ),
    );
  }
}
