import 'package:flutter/material.dart';

class AppNotification {
  final String title;
  final String message;
  final IconData icon;
  final DateTime time;
  bool isRead;

  AppNotification({
    required this.title,
    required this.message,
    required this.icon,
    required this.time,
    this.isRead = false,
  });
}

class NotificationService {
  NotificationService._internal();

  static final NotificationService instance =
      NotificationService._internal();

  final List<AppNotification> _notifications = [];

  List<AppNotification> get notifications => _notifications;

  /// Tambah notifikasi
  void addNotification({
    required String title,
    required String message,
    IconData icon = Icons.notifications,
  }) {
    _notifications.insert(
      0,
      AppNotification(
        title: title,
        message: message,
        icon: icon,
        time: DateTime.now(),
      ),
    );
  }

  /// Hapus notifikasi
  void removeNotification(AppNotification notification) {
    _notifications.remove(notification);
  }

  /// Tandai sudah dibaca
  void markAsRead(AppNotification notification) {
    notification.isRead = true;
  }

  /// Tandai semua sudah dibaca
  void markAllAsRead() {
    for (var item in _notifications) {
      item.isRead = true;
    }
  }

  /// Hapus semua
  void clearAll() {
    _notifications.clear();
  }

  /// Jumlah notifikasi belum dibaca
  int get unreadCount =>
      _notifications.where((e) => !e.isRead).length;
}