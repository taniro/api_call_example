class Album {
  int userId;
  int id;
  String title;

  Album(this.userId,this.id,this.title,);

  factory Album.fromJson(Map<String, dynamic> json){
    return switch (json){
      {
      "userId": int userId,
      "id": int id,
      "title": String title
      } => Album(userId, id, title),
      _ => throw const FormatException('Failed to load album.'),
    };
  }
  @override
  String toString() {
    return 'Album{userId: $userId, id: $id, title: $title}';
  }
}