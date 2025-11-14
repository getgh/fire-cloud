enum NotificationType {
  regular,
  important,
  wisdom,
}

class NotificationMessage {
  final String title;
  final String body;
  final NotificationType type;
  final String category;
  final DateTime timestamp;

  NotificationMessage({
    required this.title,
    required this.body,
    required this.type,
    required this.category,
    required this.timestamp,
  });

  factory NotificationMessage.fromData(Map<String, dynamic> data) {
    String typeString = data['type'] ?? 'regular';
    NotificationType type;

    switch (typeString) {
      case 'important':
        type = NotificationType.important;
        break;
      case 'wisdom':
        type = NotificationType.wisdom;
        break;
      default:
        type = NotificationType.regular;
    }

    return NotificationMessage(
      title: data['title'] ?? 'Notification',
      body: data['body'] ?? '',
      type: type,
      category: data['category'] ?? 'general',
      timestamp: DateTime.now(),
    );
  }
}
