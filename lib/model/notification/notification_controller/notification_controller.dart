import 'package:get/get.dart';

class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    this.isRead = false,
  });
}

class NotificationController extends GetxController {
  final RxList<AppNotification> notifications = <AppNotification>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));

    notifications.assignAll([
      AppNotification(
        id: "1",
        title: "Order Delivered Successfully",
        body: "Your package containing premium groceries has been delivered to your doorstep.",
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
      ),
      AppNotification(
        id: "2",
        title: "Big Discount Inside!",
        body: "Get up to 50% off on your next purchase. Valid for today only.",
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      AppNotification(
        id: "3",
        title: "Account Security Alert",
        body: "Your password was changed successfully. If this wasn't you, contact support.",
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
      ),
    ]);
    isLoading.value = false;
  }

  void markAsRead(int index) {
    var notification = notifications[index];
    notification.isRead = true;
    notifications[index] = notification;
  }

  void deleteNotification(int index) {
    notifications.removeAt(index);
  }

  void clearAll() {
    notifications.clear();
  }
}
