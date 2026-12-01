import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carepoint/routes.dart';
import 'package:carepoint/controller/home_controller.dart';
import 'package:carepoint/components/header.dart';
import 'package:carepoint/components/tip_suggestion_card.dart'; 

class TipsMenu extends StatelessWidget {
  const TipsMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Column(
      children: [
        // Top header (reusable component)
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
            padding: EdgeInsets.fromLTRB(24, 24, 24, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              
                // Section: Popular
                Text(
                  'Popular',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 16),

                // Popular banner card
                Container(
                  width: double.infinity,
                  height: 220,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x25000000),
                        blurRadius: 16,
                        offset: Offset(0, 8),
                      ),
                    ],
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://images.unsplash.com/photo-1543269865-cbf427effbad?q=80&w=800',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.85),
                        ],
                        stops: [0.35, 1.0],
                      ),
                    ),
                    padding: EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'How to recover from burnout\nduring exams',
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.25,
                          ),
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            // Button 1: Read more
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xFF2D5465).withOpacity(0.85),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Read more',
                                style: TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(width: 8),

                            // Button 2: Popular Tips
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xFF2D5465).withOpacity(0.85),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Popular Tips',
                                style: TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 28),

                // -------------------------------------------------------------
                // Section: Today's suggestion
                // -------------------------------------------------------------
                Text(
                  "Today's Suggestions",
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 16),

                // Suggestion item 1
                TipSuggestionCard(
                  title: '5-minute breathing exercise',
                  subtitle: 'A short session to ease\nintense anxiety.',
                  icon: Icons.air_rounded,
                  iconColor: Color(0xFF29B6F6),
                  iconBackgroundColor: Color(0xFFE1F5FE),
                ),
                SizedBox(height: 14),

                // Suggestion item 2
                TipSuggestionCard(
                  title: 'Building healthy sleep habits',
                  subtitle:
                      'Tips to wake up feeling\nrefreshed every day.',
                  icon: Icons.nightlight_round,
                  iconColor: Color(0xFF1B1B1B),
                  iconBackgroundColor: Color(0xFFE8F8EE),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}