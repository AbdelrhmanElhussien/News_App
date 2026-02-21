import 'package:json_annotation/json_annotation.dart';
import 'package:newsapp/api/retrofit/model/sources/source.dart';

part 'source_response.g.dart';

@JsonSerializable()
class Source_response {
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "sources")
  final List<Source>? sources;

  Source_response ({
    this.status,
    this.sources,
  });

  factory Source_response.fromJson(Map<String, dynamic> json) {
    return _$Source_responseFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$Source_responseToJson(this);
  }
}



