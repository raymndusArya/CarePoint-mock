import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carepoint/models/statistic_models.dart';
import 'package:carepoint/components/stat_card.dart';
import 'package:carepoint/models/experience_models.dart';
import 'package:carepoint/components/experience_card.dart';

class SamanthaNg extends StatelessWidget {
  const SamanthaNg({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE8EEFC),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xFF4A6659),
        elevation: 1,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          'Counselor Profile',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Color(0xFF4A6659), width: 2.0),
              ),
              child: CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  'https://images.unsplash.com/photo-1580894732444-8ecded7900cd?q=80&w=300',
                ),
              ),
            ),

            SizedBox(height: 12),
            Text(
              "Ms. Samantha Ng, B.Ed., M.Ed.",
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            Text(
              'Family Counselor',
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
            SizedBox(height: 5),
            Divider(
              color: Colors.black,
              thickness: 1,
              height: 32,
              indent: 40,
              endIndent: 40,
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  StatCard(
                    item: StatisticModel(value: '80+', label: 'Chats'),
                  ),
                  SizedBox(width: 12),
                  StatCard(
                    item: StatisticModel(
                      value: '3+',
                      label: 'Years of Experience',
                    ),
                  ),
                  SizedBox(width: 12),
                  StatCard(
                    item: StatisticModel(value: 'Fast', label: 'Response'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "About",
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Ms. Samantha Ng, B.Ed., M.Ed., is a guidance and counseling practitioner committed to helping students develop their potential, build self-confidence, and plan for their future in a positive and purposeful way.",
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 13,
                      fontWeight: FontWeight.normal,
                      color: Colors.black87,
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 24),
                  Text(
                    "Education & Experience",
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  SizedBox(height: 10),
                  ExperienceCard(
                    item: ExperienceModel(
                      role: "Bachelor's in Counseling Psychology",
                      company: 'Stanford University',
                      period: '2021 - 2025',
                    ),
                  ),

                  SizedBox(height: 10),
                  ExperienceCard(
                    item: ExperienceModel(
                      role: "Master in Counseling Psychology",
                      company: 'Stanford University',
                      period: '2025 - Present',
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
