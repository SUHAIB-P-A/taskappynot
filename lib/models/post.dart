import 'dart:convert';

List<PostData> PostDataFromJson(String str) => List<PostData>.from(
  json.decode(str).map((x) => PostData.fromJson(x)),
);

String PostDataToJson(List<PostData> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class PostData {
  final int? userId;
  final int? id;
  final String? title;
  final String? body;

  PostData({this.userId, this.id, this.title, this.body});

  PostData copyWith({int? userId, int? id, String? title, String? body}) =>
      PostData(
        userId: userId ?? this.userId,
        id: id ?? this.id,
        title: title ?? this.title,
        body: body ?? this.body,
      );

  factory PostData.fromJson(Map<String, dynamic> json) => PostData(
    userId: json["userId"],
    id: json["id"],
    title: json["title"],
    body: json["body"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "id": id,
    "title": title,
    "body": body,
  };
}
