class NotificationModel {
  final String title;
  final String subtitle;
  final String oldPrice;
  final String time;
  final bool isUnread;
  final String imagePath;

  NotificationModel({
    required this.title,
    required this.subtitle,
    required this.oldPrice,
    required this.time,
    required this.isUnread,
    required this.imagePath,
  });
}

class NotificationData {
  static final List<NotificationModel> today = [
    NotificationModel(
      title: "We Have New\nProducts With Offers",
      subtitle: "\$364.95",
      oldPrice: "\$260.00",
      time: "6 min ago",
      isUnread: true,
      imagePath: "assets/images/notification/nike_blue.png",
    ),
    NotificationModel(
      title: "We Have New\nProducts With Offers",
      subtitle: "\$364.95",
      oldPrice: "\$260.00",
      time: "26 min ago",
      isUnread: true,
      imagePath: "assets/images/notification/nike_red.png",
    ),
  ];

  static final List<NotificationModel> yesterday = [
    NotificationModel(
      title: "We Have New\nProducts With Offers",
      subtitle: "\$364.95",
      oldPrice: "\$260.00",
      time: "4 day ago",
      isUnread: false,
      imagePath: "assets/images/notification/nike_white.png",
    ),
    NotificationModel(
      title: "We Have New\nProducts With Offers",
      subtitle: "\$364.95",
      oldPrice: "\$260.00",
      time: "4 day ago",
      isUnread: false,
      imagePath: "assets/images/notification/nike_black.png",
    ),
  ];
}
