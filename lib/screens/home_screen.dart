import 'package:flutter/material.dart';
import '../screens/doctor_details_screen.dart';

import '../widgets/header_widget.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/speciality_card.dart';
import '../widgets/doctor_card.dart';
import '../widgets/doctor_info_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeaderWidget(),
                const SizedBox(height: 20),
                const SearchBarWidget(),
                const SizedBox(height: 20),
                _buildQuickActions(context),
                const SizedBox(height: 30),
                _buildSpecialities(),
                const SizedBox(height: 30),
                _buildSpecialists(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final horizontalPadding = 20.0; // din Padding(all: 20)
    final spacing = 12.0;
    final avail = w - horizontalPadding * 2;

    final cardW2 = (avail - spacing) / 2;      // 2 pe primul rând
    final cardW3 = (avail - spacing * 2) / 3;  // 3 pe al doilea rând

    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: cardW2,
              child: _buildActionCard('Book Appointment', 'book.png', 120),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: cardW2,
              child: _buildActionCard('Instant Video Consult', 'instant_video_consulting.png', 120),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            SizedBox(
              width: cardW3,
              child: _buildActionCard('Medicines', 'medicine.png', 100),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: cardW3,
              child: _buildActionCard('Lab Tests', 'lab_tests.png', 100),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: cardW3,
              child: _buildActionCard('Emergency', 'emergency.png', 100),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(String title, String imagePath, double imageHeight) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: SizedBox(
              height: imageHeight,
              width: double.infinity,
              child: Image.asset(
                'assets/images/$imagePath',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }





  Widget _buildSpecialities() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Specialities most relevant to you',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: const [
              SpecialityCard(icon: Icons.remove_red_eye_outlined, label: 'Eye Specialist'),
              SpecialityCard(icon: Icons.medical_services_outlined, label: 'Dentist'),
              SpecialityCard(icon: Icons.favorite_border, label: 'Cardiologist'),
              SpecialityCard(icon: Icons.air, label: 'Pulmonologist'),
              SpecialityCard(icon: Icons.person_outline, label: 'Physiotherapy'),
            ],
          ),
        ),
      ],
    );
  }


  Widget _buildSpecialists(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Specialists',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('View all >'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: DoctorCard(
                imagePath: 'assets/images/doctor1.png',
                name: 'Dr. Arman Reza',
                speciality: 'General Practitioner',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DoctorDetailsScreen()),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DoctorCard(
                imagePath: 'assets/images/doctor2.png',
                name: 'Dr. Rakib Hasan',
                speciality: 'General Practitioner',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DoctorDetailsScreen()),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
