class Item {
  final String id;
  final String title;
  final bool isDone;

  Item({required this.id, required this.title, this.isDone = false});

  Item copyWith({String? title, bool? isDone}) {
    return Item(
      id: id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone,
    };
  }

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      title: json['title'],
      isDone: json['isDone'],
    );
  }
}
