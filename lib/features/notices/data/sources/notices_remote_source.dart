import 'package:dio/dio.dart';

import '../dto/notices_response_dto.dart';

/// Talks to the notices API. Errors are left as [DioException]; the
/// repository turns them into app errors.
class NoticesRemoteSource {
  NoticesRemoteSource(this._dio);

  final Dio _dio;

  Future<NoticesResponseDto> fetchNotices() async {
    final response = await _dio.get<Map<String, dynamic>>('/notices');
    return NoticesResponseDto.fromJson(response.data!);
  }

  Future<void> markRead(String id) => _dio.post<void>('/notices/$id/read');

  Future<void> markUnread(String id) =>
      _dio.post<void>('/notices/$id/unread');

  Future<void> markAllRead() => _dio.post<void>('/notices/read-all');
}
