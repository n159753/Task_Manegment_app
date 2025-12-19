class Tasks {
  String title;
  String description;
  DateTime date;
  String userId;
  bool isDone;
  String level;
  final String? docId;

  Tasks(
    this.title,
    this.description,
    this.date,
    this.userId,
    this.isDone,
    this.level,
    this.docId,
  );

  // convert to Map to be stored in GS
  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "description": description,
      "date": date.toIso8601String(),
      "userId": userId,
      "isDone": isDone,
      "level": level,
      "docId": docId,
    };
  }

  //retrieve from GS
  factory Tasks.fromMap(Map<String, dynamic> map) {
    return Tasks(
      map["title"],
      map["description"],
      //to be showed in textformfield
      DateTime.parse(map["date"]),
      map["userId"],
      map["isDone"] ?? false,
      map["level"] ?? "Medium",
      map["docId"],
    );
  }
}
