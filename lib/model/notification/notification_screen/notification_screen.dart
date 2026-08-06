import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../notification_controller/notification_controller.dart';

class NotificationScreen extends GetWidget<NotificationController> {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FFF8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          Obx(() => controller.notifications.isNotEmpty
              ? TextButton(
            onPressed: () => controller.clearAll(),
            child: const Text(
              "Clear All",
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          )
              : const SizedBox.shrink()),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xff22C55E)),
          );
        }

        if (controller.notifications.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Color(0xffE8FFF1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.notifications_off_outlined, size: 60, color: Color(0xff22C55E)),
                ),
                const SizedBox(height: 16),
                const Text(
                  "No Notifications Yet",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                const SizedBox(height: 8),
                Text(
                  "We'll notify you when something arrives.",
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.notifications.length,
          padding: const EdgeInsets.symmetric(vertical: 12),
          itemBuilder: (context, index) {
            final item = controller.notifications[index];

            return Dismissible(
              key: Key(item.id),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                color: Colors.red.shade100,
                child: const Icon(Icons.delete_outline, color: Colors.red, size: 28),
              ),
              onDismissed: (direction) {
                controller.deleteNotification(index);
              },
              child: GestureDetector(
                onTap: () => controller.markAsRead(index),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: item.isRead ? Colors.white : const Color(0xffE8FFF1).withOpacity(0.4),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: item.isRead ? Colors.grey.shade200 : const Color(0xff22C55E).withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: item.isRead ? Colors.grey.shade100 : const Color(0xffE8FFF1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.isRead ? Icons.notifications_none : Icons.notifications_active,
                          color: item.isRead ? Colors.grey : const Color(0xff22C55E),
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    item.title,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: item.isRead ? FontWeight.w500 : FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                                if (!item.isRead)
                                  Container(
                                    height: 8,
                                    width: 8,
                                    decoration: const BoxDecoration(
                                      color: Color(0xff22C55E),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.body,
                              style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.3),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "${item.timestamp.hour}:${item.timestamp.minute.toString().padLeft(2, '0')}",
                              style: TextStyle(fontSize: 11, color: Colors.grey.shade400, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
