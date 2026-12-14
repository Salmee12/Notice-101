import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

/// One notice exactly as the API sends it (snake_case JSON).
@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory NoticeDto({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? link,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  /// An unknown category falls back to `general` instead of crashing.
  Notice toEntity() => Notice(
    id: id,
    category:
        NoticeCategory.values.asNameMap()[category] ?? NoticeCategory.general,
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: publishedAt,
    isRead: isRead,
    link: link,
  );
}
