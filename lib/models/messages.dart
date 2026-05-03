class Messages {
  String? id;
  final String senderId;
  final String receiverId;
  final String text;
  final String datetime;

  Messages({
    this.id,
    required this.senderId,
    required this.receiverId,
    required this.text,
    required this.datetime,
  });

  factory Messages.fromJson(Map<String, dynamic> json) {
    return Messages(
      id: json['id'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      text: json['text'],
      datetime: json['datetime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'text': text,
      'datetime': datetime,
    };
  }
}