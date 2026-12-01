import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carepoint/models/notification_models.dart';

// Simple model for notification items


class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  // Dummy notification data for a health/wellbeing app (CarePoint)
  static final List<NotificationItem> notifications = [
    NotificationItem(
      title: "It's time to drink water!",
      message: "Remember to drink water throughout the day.",
      time: '10 min ago',
      icon: Icons.water_drop_rounded,
      iconColor: Color(0xFF2D5465),
      isRead: false,
    ),
    NotificationItem(
      title: 'Your mood today',
      message: "How are you feeling today? Check in with your mood in just one minute.",
      time: '2 hours ago',
      icon: Icons.mood_rounded,
      iconColor: Color(0xFF4A6659),
      isRead: false,
    ),
    NotificationItem(
      title: 'Take a Short Eye Break',
      message: "You've been on screen for quite a while. Close your eyes and relax for a moment.",
      time: 'Yesterday, 16:30',
      icon: Icons.remove_red_eye_rounded,
      iconColor: Color(0xFFE5A93C),
      isRead: true,
    ),
    NotificationItem(
      title: 'Welcome to CarePoint!',
      message: 'Start your journey to a healthier, more organized life with us.',
      time: '3 days ago',
      icon: Icons.favorite_rounded,
      iconColor: Color(0xFFC62828),
      isRead: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final greenColor = Color(0xFF4A6659);
    final backgroundColor = Color(0xFFF7F9FD);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: greenColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Notifications',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: notifications.isEmpty
          ? _buildEmptyState()
          : ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              itemCount: notifications.length,
              separatorBuilder: (context, index) => SizedBox(height: 14),
              itemBuilder: (context, index) {
                final item = notifications[index];
                return _buildNotificationCard(item);
              },
            ),
    );
  }

  // Notification card layout
  Widget _buildNotificationCard(NotificationItem item) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: item.isRead ? Colors.transparent : Color(0xFF4A6659).withOpacity(0.2),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon box
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: item.iconColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(item.icon, color: item.iconColor, size: 24),
          ),
          SizedBox(width: 14),

          // Notification text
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
                          fontFamily: 'PlusJakartaSans',
                          fontSize: 15,
                          fontWeight: item.isRead ? FontWeight.w500 : FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    Text(
                      item.time,
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Text(
                  item.message,
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 13,
                    height: 1.4,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),

          // Unread indicator dot
          if (!item.isRead) ...[
            SizedBox(width: 8),
            Container(
              margin: EdgeInsets.only(top: 4),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: Color(0xFF4A6659),
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // Empty state when there are no notifications
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_off_outlined, size: 70, color: Colors.grey.shade400),
          SizedBox(height: 16),
          Text(
            'No notifications yet',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}