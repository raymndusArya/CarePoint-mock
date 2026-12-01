import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carepoint/models/statistic_models.dart';
import 'package:carepoint/components/stat_card.dart';
import 'package:carepoint/models/experience_models.dart';
import 'package:carepoint/components/experience_card.dart';

class CherylTan extends StatelessWidget {
  const CherylTan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE8EEFC),
      appBar: AppBar(
        backgroundColor: Color(0xFF4A6659),
        elevation: 0,
        centerTitle: true,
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
                  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=300',
                ),
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Ms. Cheryl Tan, B.Psych., M.Psych.',
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black87,
              ),
            ),
            Text(
              "Academic Counselor",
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
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Row(
                children: [
                  StatCard(
                    item: StatisticModel(value: '150+', label: 'Chats'),
                  ),
                  SizedBox(width: 14),
                  StatCard(
                    item: StatisticModel(
                      value: '8+',
                      label: 'Years Experience',
                    ),
                  ),
                  SizedBox(width: 12),
                  StatCard(
                    item: StatisticModel(value: 'Fast', label: 'Response'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Experienced in helping middle and high school students navigate academic challenges and emotional stress with an empathetic, solution-focused approach. I am committed to creating a safe space where young people can talk openly.',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 13,
                      color: Colors.black87,
                      fontWeight: FontWeight.normal,
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 26),
                  Text(
                    'Education & Experience',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 16,
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 10),
                  ExperienceCard(
                    item: ExperienceModel(
                      role: "Bachelor's in Psychology",
                      company: 'University of Indonesia',
                      period: '2014 - 2016',
                    ),
                  ),
                  SizedBox(height: 12),

                  ExperienceCard(
                    item: ExperienceModel(
                      role: 'Senior Counselor',
                      company: 'Bukit Sion High School Jakarta',
                      period: '2019 - 2021',
                    ),
                  ),
                SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
