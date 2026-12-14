import 'package:freezed_annotation/freezed_annotation.dart';

import 'notice_dto.dart';

part 'notices_response_dto.freezed.dart';
part 'notices_response_dto.g.dart';

/// Body of `GET /notices`: `{ server_time, notices: [...] }`.
@freezed
abstract class NoticesResponseDto with _$NoticesResponseDto {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory NoticesResponseDto({
    required DateTime serverTime,
    required List<NoticeDto> notices,
  }) = _NoticesResponseDto;

  factory NoticesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseDtoFromJson(json);
}
