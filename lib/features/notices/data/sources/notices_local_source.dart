import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';

/// Saves the IDs of read notices on the device, so read state survives an
/// app restart even though the mock server forgets it.
class NoticesLocalSource {
  Future<Set<String>> readIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(AppConstants.readNoticeIdsKey)?.toSet() ?? {};
  }

  Future<void> addReadIds(Iterable<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    final all = (await readIds())..addAll(ids);
    await prefs.setStringList(AppConstants.readNoticeIdsKey, all.toList());
  }
}
