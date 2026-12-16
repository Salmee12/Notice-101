import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';

/// Saves the user's read and unread choices on the device, so they survive an
/// app restart even though the mock server forgets them.
class NoticesLocalSource {
  /// Notice ID -> read. A notice the user never changed is not in the map.
  ///
  /// Unread is stored too: some notices start out read, so leaving out their
  /// ID would not keep them unread.
  Future<Map<String, bool>> readFlags() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      for (final id
          in prefs.getStringList(AppConstants.readNoticeIdsKey) ?? <String>[])
        id: true,
      for (final id
          in prefs.getStringList(AppConstants.unreadNoticeIdsKey) ?? <String>[])
        id: false,
    };
  }

  Future<void> saveFlags(Iterable<String> ids, {required bool isRead}) async {
    final prefs = await SharedPreferences.getInstance();
    final flags = {...await readFlags(), for (final id in ids) id: isRead};
    await prefs.setStringList(AppConstants.readNoticeIdsKey, [
      for (final MapEntry(:key, :value) in flags.entries)
        if (value) key,
    ]);
    await prefs.setStringList(AppConstants.unreadNoticeIdsKey, [
      for (final MapEntry(:key, :value) in flags.entries)
        if (!value) key,
    ]);
  }
}
