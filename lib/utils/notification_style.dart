import 'package:flutter/material.dart';
import '../models/notification_model.dart';

class NotificationStyle {
  final Color backgroundColor;
  final Color textColor;
  final IconData icon;
  final Color accentColor;

  NotificationStyle({
    required this.backgroundColor,
    required this.textColor,
    required this.icon,
    required this.accentColor,
  });

  static NotificationStyle getStyle(NotificationType type) {
    switch (type) {
      case NotificationType.regular:
        return NotificationStyle(
          backgroundColor: Colors.grey[200]!,
          textColor: Colors.grey[800]!,
          icon: Icons.message,
          accentColor: Colors.grey,
        );
      case NotificationType.important:
        return NotificationStyle(
          backgroundColor: Colors.red[100]!,
          textColor: Colors.red[900]!,
          icon: Icons.warning,
          accentColor: Colors.red,
        );
      case NotificationType.wisdom:
        return NotificationStyle(
          backgroundColor: Colors.purple[100]!,
          textColor: Colors.purple[900]!,
          icon: Icons.lightbulb,
          accentColor: Colors.purple,
        );
    }
  }
}
