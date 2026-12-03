import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carepoint/routes.dart';
import 'package:carepoint/controller/home_controller.dart';
import 'package:carepoint/components/header.dart';
import 'package:carepoint/components/consultation_card.dart';

class ChatMenu extends StatelessWidget {
  const ChatMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Column(
      children: [
        // Top header, using the reusable component
        Header(
          name: controller.userName,
          avatarPath: controller.avatarPath,
          onNotificationTap: () {
            Get.toNamed(Routes.notificationPage);
          },
        ),

        // Scrollable content
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(24, 28, 24, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Page title
                Text(
                  'Choose a Consultation Method',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 8),

                // Page description
                Text(
                  "We're ready to listen to you. Choose the way that feels most comfortable for you.",
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 13,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 24),

                // Anonymous chat card
                ConsultationCard(
                  title: 'Anonymous Chat',
                  description: 'Have an in-depth anonymous consultation with our professional counselors.',
                  actionText: 'Start Chatting Now',
                  icon: Icons.visibility_off_rounded,
                  backgroundColor: Color(0xFFF1F6F9),
                  iconBoxColor: Color(0xFF455A52),
                  textWeight: FontWeight.bold,
                  iconColor: Colors.white,
                  textColor: Colors.black87,
                  subtitleColor: Colors.black87,
                  dividerColor: Colors.black12,
                  onTap: () {
                    Get.toNamed("/searching");
                  },
                ),
                SizedBox(height: 16),

                // Counselor search card
                ConsultationCard(
                  title: 'Find a Counselor',
                  description: 'Find a counselor who fits your needs.',
                  actionText: 'Start Searching',
                  textWeight: FontWeight.bold,
                  icon: Icons.search_rounded,
                  backgroundColor: Color(0xFF2D5465),
                  iconBoxColor: Color(0xFF3F6575),
                  iconColor: Colors.white,
                  textColor: Colors.white,
                  subtitleColor: Colors.white70,
                  dividerColor: Colors.white24,
                  onTap: () {
                    Get.toNamed(Routes.conselorPage);
                  },
                ),
                SizedBox(height: 16),

                // Create schedule card (cream background)
                ConsultationCard(
                  title: 'Create a Schedule',
                  description: 'Create a consultation schedule to set up a conversation with a counselor.',
                  actionText: 'Create Now',
                  icon: Icons.calendar_month_rounded,
                  backgroundColor: Color(0xFFFAF2E6),
                  iconBoxColor: Color(0xFF455A52),
                  textWeight: FontWeight.bold,
                  iconColor: Colors.white,
                  textColor: Colors.black87,
                  subtitleColor: Color(0xFF64615C),
                  dividerColor: Colors.black12,
                  onTap: () {
                    // TODO: Action to create a schedule
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
