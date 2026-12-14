import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_switch.g.dart';

/// Makes the next load or save of the mock API fail once, so the error
/// state and the rollback can be shown on demand. There are no random
/// errors anywhere else.
class DebugSwitch {
  bool _failNextLoad = false;
  bool _failNextSave = false;

  void failNextLoad() => _failNextLoad = true;

  void failNextSave() => _failNextSave = true;

  /// Returns true once after [failNextLoad], then resets.
  bool consumeLoadFailure() {
    final fail = _failNextLoad;
    _failNextLoad = false;
    return fail;
  }

  /// Returns true once after [failNextSave], then resets.
  bool consumeSaveFailure() {
    final fail = _failNextSave;
    _failNextSave = false;
    return fail;
  }
}

@Riverpod(keepAlive: true)
DebugSwitch debugSwitch(Ref ref) => DebugSwitch();
