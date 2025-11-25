class Amiibo {
  final String head;
  final String tail;
  final String name;
  final String gameSeries;
  final String image;

  Amiibo({
    required this.head,
    required this.tail,
    required this.name,
    required this.gameSeries,
    required this.image,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      head: json['head']?.toString() ?? '',
      tail: json['tail']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      gameSeries: json['gameSeries']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'head': head,
      'tail': tail,
      'name': name,
      'gameSeries': gameSeries,
      'image': image,
    };
  }

  // equality by head (unique)
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Amiibo && runtimeType == other.runtimeType && head == other.head;

  @override
  int get hashCode => head.hashCode;
}
