// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'source_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Source_response _$Source_responseFromJson(Map<String, dynamic> json) =>
    Source_response(
      status: json['status'] as String?,
      sources: (json['sources'] as List<dynamic>?)
          ?.map((e) => Source.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$Source_responseToJson(Source_response instance) =>
    <String, dynamic>{'status': instance.status, 'sources': instance.sources};
