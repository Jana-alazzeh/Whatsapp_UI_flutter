class Users {
  int? id;
  String? name;
  String? imageURL;
  String? lastMessage;
  String? time;
  bool? isOnline;
  int? unreadCount;
  String? status;

  Users({
    required this.id,
    required this.name,
    required this.imageURL,
    this.lastMessage,
    this.time,
    this.isOnline,
    this.unreadCount,
    this.status,
  });
}