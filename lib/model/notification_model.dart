class NotificationModel {
  int id;
  String title;
  String body;
  DateTime createdAt;
  String sentBy;
  bool isSent;

  NotificationModel(
    this.isSent,
    this.sentBy,
    this.id, {
    required this.body,
    required this.title,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      json['isSent'] ?? false,
      json['sentBy'] ?? '',
      json['id'] ?? 0,
      body: json['body'] ?? '',
      title: json['title'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'createdAt': createdAt.toIso8601String(),
      'sentBy': sentBy,
      'isSent': isSent,
    };
  }
}
