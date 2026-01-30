class Rating {
  int? id;
  String name;
  int score;
  String comment;

  Rating({
    this.id,
    required this.name,
    required this.score,
    required this.comment,
  });

  // Mengubah object ke Map (untuk SQLite)
  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'score': score, 'comment': comment};
  }
}
