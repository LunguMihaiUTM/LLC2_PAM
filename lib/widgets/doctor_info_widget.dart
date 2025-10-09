import 'package:flutter/material.dart';

class DoctorInfoWidget extends StatelessWidget {
  const DoctorInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage('assets/images/emma.png'),
              backgroundColor: Colors.transparent,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Dr. Emma Kathrin',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Cardiologist',
                    style: TextStyle(fontSize: 16, color: Color(0xFF009688)),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'MBBS',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // --- Rating / Years / Patients row ---
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStatColumn(
              icon: Icons.star,
              value: '4.3',
              label: 'Rating & Review',
              color: Color(0xFFFFBA55)
            ),
            _verticalDivider(),
            _buildStatColumn(
              icon: Icons.work_outline,
              value: '14',
              label: 'Years of work',
            ),
            _verticalDivider(),
            _buildStatColumn(
              icon: Icons.people_outline,
              value: '125',
              label: 'No. of patients',
            ),
          ],
        ),
      ],
    );
  }

  static Widget _buildStatColumn({
    required IconData icon,
    required String value,
    required String label,
    Color color = const Color(0xFF009688), // default teal
  }) {
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 4),
              Text(
                value,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  static Widget _verticalDivider() {
    return Container(
      width: 1,
      height: 35,
      color: Colors.grey.shade300,
    );
  }
}
