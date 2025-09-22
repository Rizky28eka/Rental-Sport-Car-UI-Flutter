class NotificationModel {
  final String title;
  final String message;
  final String time;
  bool isRead;

  NotificationModel({
    required this.title,
    required this.message,
    required this.time,
    this.isRead = false,
  });

  static List<NotificationModel> notificationList = [
    NotificationModel(
      title: 'Booking Confirmed',
      message: 'Your booking for Lamborghini has been confirmed.',
      time: '10:00 AM',
    ),
    NotificationModel(
      title: 'Booking Reminder',
      message: 'Your booking for Mercedes is tomorrow.',
      time: 'Yesterday',
      isRead: true,
    ),
    NotificationModel(
      title: 'Payment Successful',
      message: 'Your payment of \$250 has been received.',
      time: '2 days ago',
      isRead: true,
    ),
  ];
}
