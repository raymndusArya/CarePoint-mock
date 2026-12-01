import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carepoint/models/statistic_models.dart';
import 'package:carepoint/components/stat_card.dart';
import 'package:carepoint/models/experience_models.dart';
import 'package:carepoint/components/experience_card.dart';

class NadinePratama extends StatelessWidget {
  const NadinePratama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE8EEFC),
      appBar: AppBar(
        backgroundColor: Color(0xFF4A6659),
        elevation: 1,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        centerTitle: true,
        title: Text(
          'Counselor Profile',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Contoh 1: Bulat Lingkaran (CircleAvatar)
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Color(0xFF4A6659), width: 2.0),
              ),
              child: CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=300',
                ),
              ),
            ),

            SizedBox(height: 12),
            Text(
              'Ms. Nadine Pratama, B.Psych., M.Psych.',
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            Text(
              'Academic Counselor',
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
                    item: StatisticModel(value: '3+', label: 'Years of Experience'),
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
              padding: EdgeInsets.symmetric(horizontal: 20),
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
                    'Ms. Nadine Pratama, B.Psych., M.Psych., is a guidance and counseling practitioner dedicated to helping students unlock their potential, build self-confidence, and plan a positive, well-directed future.',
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
                    'Education & Experience',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 10),
                  // Letakkan di bawah teks 'Pendidikan dan Pengalaman':
                  // Contoh list pengalaman kerja:
                  ExperienceCard(
                    item: ExperienceModel(
                      role: "Bachelor's in Psychology",
                      company: 'Harvard University',
                      period: '2021 - 2025',
                    ),
                  ),
                  SizedBox(height: 12),

                  ExperienceCard(
                    item: ExperienceModel(
                      role: "Master's in Psychology",
                      company: 'Harvard University',
                      period: '2025 - Present',
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 100),

            // Atau Contoh 2: Kotak Sudut Melengkung (ClipRRect)
            // (Aktifkan jika lebih suka bentuk kotak melengkung)
            /*
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=300',
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            */
          ],
        ),
      ),
    );
  }
}
