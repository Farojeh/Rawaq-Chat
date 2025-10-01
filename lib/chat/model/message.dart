class Message {
  final String id;
  final String userid;
  final String username;
  final String content;
  final String date;

  Message({
    required this.id,
    required this.userid,
    required this.username,
    required this.content,
    required this.date,
  });

factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json["id"].toString(),
      userid: json["user_id"].toString(),
      username: json["username"] ?? "",
      content: json["content"] ?? "",
      date: json["created_at"] ?? "",
    );
  }
  
}
