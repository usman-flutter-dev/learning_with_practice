// album_model.dart

// The Model Class is a blueprint for the data we expect from the API.
// Each album object from the API will be converted into an instance of this class.
class AlbumFakeApi {
  // properties
  // Why final?
  final int? albumId;
  final int? id;
  final String? title;
  final String? url;
  final String? thumbnailUrl;
  // constructor // initialize
  AlbumFakeApi({
    // why required?
    required this.albumId,
    required this.id,
    required this.title,
    required this.url,
    required this.thumbnailUrl,
  });

  // This is a Factory Constructor. It's a method that knows how to
  // create an AlbumFakeApi object from a Map (which is what JSON is parsed into).
  factory AlbumFakeApi.fromJson(Map<String, dynamic> json) {
    return AlbumFakeApi(
      // We safely pull the value for the key "albumId" from the JSON map.
      albumId: json["albumId"],
      id: json["id"],
      title: json["title"],
      url: json["url"],
      thumbnailUrl: json["thumbnailUrl"],
    );
  }
}
