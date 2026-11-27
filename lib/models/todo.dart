class Todo {
  Todo({required this.title, required this.dateTime, required this.isDone});

  Todo.fromJson(Map<String, dynamic> json)
    : title = json['title'],
      dateTime = DateTime.parse(json['dateTime']),
      isDone = json['isDone'];

  String title;
  DateTime dateTime;
  bool isDone = false;

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'dateTime': dateTime.toIso8601String(),
      'isDone': isDone,
    };
  }
}
