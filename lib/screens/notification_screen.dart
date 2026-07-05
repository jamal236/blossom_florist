import 'package:flutter/material.dart';

import '../services/notification_service.dart';
import '../utils/constants.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState
    extends State<NotificationScreen> {

  String _timeAgo(DateTime time) {
    final difference = DateTime.now().difference(time);

    if (difference.inSeconds < 60) {
      return "Baru saja";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes} menit lalu";
    } else if (difference.inHours < 24) {
      return "${difference.inHours} jam lalu";
    } else {
      return "${difference.inDays} hari lalu";
    }
  }

  @override
  Widget build(BuildContext context) {

    final notifications =
        NotificationService.instance.notifications;

    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Notifikasi",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [

          if (notifications.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.done_all),
              tooltip: "Tandai semua dibaca",
              onPressed: () {
                setState(() {
                  NotificationService.instance
                      .markAllAsRead();
                });
              },
            ),

          if (notifications.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: "Hapus semua",
              onPressed: () {
                setState(() {
                  NotificationService.instance
                      .clearAll();
                });
              },
            ),

        ],
      ),

      body: notifications.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [

                  Icon(
                    Icons.notifications_none,
                    size: 90,
                    color: Colors.grey,
                  ),

                  SizedBox(height: 20),

                  Text(
                    "Belum ada notifikasi",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Notifikasi pesanan akan muncul di sini.",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                ],
              ),
            )

          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              itemBuilder: (context, index) {

                final notification =
                    notifications[index];

                return Dismissible(
                  key: ValueKey(notification.time),

                  direction:
                      DismissDirection.endToStart,

                  background: Container(
                    alignment: Alignment.centerRight,
                    padding:
                        const EdgeInsets.only(right: 25),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                    ),
                  ),

                  onDismissed: (_) {
                    setState(() {
                      NotificationService.instance
                          .removeNotification(
                              notification);
                    });
                  },

                  child: Card(
                    margin:
                        const EdgeInsets.only(bottom: 15),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                    child: ListTile(

                      contentPadding:
                          const EdgeInsets.all(15),

                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor:
                            notification.isRead
                                ? Colors.grey.shade300
                                : AppColors.primary,

                        child: Icon(
                          notification.icon,
                          color: Colors.white,
                        ),
                      ),

                      title: Text(
                        notification.title,
                        style: const TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      subtitle: Padding(
                        padding:
                            const EdgeInsets.only(
                                top: 6),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Text(
                              notification.message,
                            ),

                            const SizedBox(height: 6),

                            Text(
                              _timeAgo(
                                  notification.time),
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),

                          ],
                        ),
                      ),

                      trailing:
                          notification.isRead
                              ? null
                              : Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      const BoxDecoration(
                                    color: Colors.red,
                                    shape:
                                        BoxShape.circle,
                                  ),
                                ),

                      onTap: () {
                        setState(() {
                          NotificationService.instance
                              .markAsRead(
                                  notification);
                        });
                      },

                    ),
                  ),
                );
              },
            ),
    );
  }
}