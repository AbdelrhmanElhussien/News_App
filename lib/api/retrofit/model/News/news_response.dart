import 'package:json_annotation/json_annotation.dart';
import 'package:newsapp/api/retrofit/model/News/news.dart';

part 'news_response.g.dart';

@JsonSerializable()
class News_response {
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "totalResults")
  final int? totalResults;
  @JsonKey(name: "articles")
  final List<News>? articles;

  News_response ({
    this.status,
    this.totalResults,
    this.articles,
  });

  factory News_response.fromJson(Map<String, dynamic> json) {
    return _$News_responseFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$News_responseToJson(this);
  }
}




