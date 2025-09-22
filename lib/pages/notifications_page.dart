
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Model/notificationModel.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications', style: theme.headlineSmall),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: NotificationModel.notificationList.isEmpty
          ? Center(
              child: Text(
                'No notifications found.',
                style: theme.bodyLarge,
              ),
            )
          : ListView.builder(
              itemCount: NotificationModel.notificationList.length,
              itemBuilder: (context, index) {
                final notification = NotificationModel.notificationList[index];
                return FadeInUp(
                  duration: const Duration(milliseconds: 500),
                  delay: Duration(milliseconds: 100 * index),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        notification.isRead = !notification.isRead;
                      });
                    },
                    child: NotificationItem(
                      title: notification.title,
                      message: notification.message,
                      time: notification.time,
                      isRead: notification.isRead,
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  const NotificationItem({
    super.key,
    required this.title,
    required this.message,
    required this.time,
    required this.isRead,
  });

  final String title;
  final String message;
  final String time;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: isRead ? Colors.white : const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isRead ? Colors.grey.withOpacity(0.2) : const Color(0xFFFFD54F)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color.fromARGB(255, 255, 164, 7).withOpacity(0.1),
            ),
            child: Icon(
              Icons.notifications_active,
              color: const Color.fromARGB(255, 255, 164, 7),
              size: 24.sp,
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  message,
                  style: theme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(width: 2.w),
          Text(
            time,
            style: theme.bodySmall?.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
