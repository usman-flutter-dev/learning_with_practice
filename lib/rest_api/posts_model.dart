class PostsModel {
  // Properties
  int? userId;
  int? id;
  String? title;
  String? url;
  String? thumbnailUrl;

  // Concstructor
  PostsModel({this.userId, this.id, this.title, this.url, this.thumbnailUrl});

  // Factory Constructor
  // How to create an Object for Object returned from the API response
  factory PostsModel.fromJson(Map<String, dynamic> json) {
    return PostsModel(
      userId: json["userId"],
      id: json["id"],
      title: json["title"],
      url: json["url"],
      thumbnailUrl: json["thumbnailUrl"],
    );
  }
}
