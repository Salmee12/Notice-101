import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/debug/debug_switch.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/mock_adapter.dart';
import '../../domain/repositories/notices_repository.dart';
import '../repositories/notices_repository_impl.dart';
import '../sources/notices_local_source.dart';
import '../sources/notices_remote_source.dart';

part 'notices_data_providers.g.dart';

/// Kept alive so the mock server's in-memory read flags last for the
/// whole app session.
@Riverpod(keepAlive: true)
Dio dio(Ref ref) =>
    buildDio(MockNoticesAdapter(debugSwitch: ref.watch(debugSwitchProvider)));

/// The only provider the presentation layer reads from here. It is typed as
/// the domain contract, so callers never see the data classes.
@Riverpod(keepAlive: true)
NoticesRepository noticesRepository(Ref ref) => NoticesRepositoryImpl(
  NoticesRemoteSource(ref.watch(dioProvider)),
  NoticesLocalSource(),
);
