// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticesResponseDto _$NoticesResponseDtoFromJson(Map<String, dynamic> json) =>
    _NoticesResponseDto(
      serverTime: DateTime.parse(json['server_time'] as String),
      notices: (json['notices'] as List<dynamic>)
          .map((e) => NoticeDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NoticesResponseDtoToJson(_NoticesResponseDto instance) =>
    <String, dynamic>{
      'server_time': instance.serverTime.toIso8601String(),
      'notices': instance.notices,
    };
