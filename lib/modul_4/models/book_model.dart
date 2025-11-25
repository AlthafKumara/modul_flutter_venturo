class Book {
  int id;
  String title;
  String description;
  String genre;
  String writer;
  int userId;

  Book({
    required this.id,
    required this.title,
    required this.description,
    required this.genre,
    required this.writer,
    required this.userId,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: int.parse(json['id'].toString()),
      title: json['title'],
      description: json['description'],
      genre: json['genre'],
      writer: json['writer'],
      userId: json['user_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'genre': genre,
      'writer': writer,
      'user_id': userId,
    };
  }
}
