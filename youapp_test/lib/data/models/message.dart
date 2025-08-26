class MessageModel {
  final String id;
  final String fromUserId;
  final String toUserId;
  final String content;
  final DateTime createdAt;

  MessageModel({
    required this.id,
    required this.fromUserId,
    required this.toUserId,
    required this.content,
    required this.createdAt,
  });

  factory MessageModel.fromJson(Map<String, dynamic> j) => MessageModel(
    id: j['id'] ?? j['_id'],
    fromUserId: j['fromUserId'],
    toUserId: j['toUserId'],
    content: j['content'],
    createdAt: DateTime.parse(j['createdAt'].toString()),
  );
}