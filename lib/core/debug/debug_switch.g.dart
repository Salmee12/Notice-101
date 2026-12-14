// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_switch.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(debugSwitch)
const debugSwitchProvider = DebugSwitchProvider._();

final class DebugSwitchProvider
    extends $FunctionalProvider<DebugSwitch, DebugSwitch, DebugSwitch>
    with $Provider<DebugSwitch> {
  const DebugSwitchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugSwitchProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugSwitchHash();

  @$internal
  @override
  $ProviderElement<DebugSwitch> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DebugSwitch create(Ref ref) {
    return debugSwitch(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugSwitch value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugSwitch>(value),
    );
  }
}

String _$debugSwitchHash() => r'0d9ee654927aca8823f4542ca80c99e2a23a93aa';
