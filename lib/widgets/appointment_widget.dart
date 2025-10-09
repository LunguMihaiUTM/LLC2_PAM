import 'package:flutter/material.dart';

class AppointmentWidget extends StatelessWidget {
  const AppointmentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 50,
            decoration: const BoxDecoration(
              color: Color(0xFFE0F2F1), // light mint green header bar
              borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'In-Clinic Appointment',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  '৳1,000',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF009688),
                  ),
                ),
              ],
            ),
          ),

          // Card content
          Padding(
            padding:
            const EdgeInsets.fromLTRB(16, 18, 16, 18), // more breathing room
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHospitalInfo(),
                const SizedBox(height: 18),
                _buildDateTabs(),
                const SizedBox(height: 18),
                _buildTimeChips(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- HOSPITAL INFO ----------------
  Widget _buildHospitalInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Evercare Hospital Ltd.',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Boshundhora, Dhaka',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                '2 More clinic',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF2F80ED),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          '20 mins or less wait time',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  // ---------------- DATE TABS ----------------
  Widget _buildDateTabs() {
    const teal = Color(0xFF009688);

    Widget tab(String title, String subtitle, bool selected,
        {Color subtitleColor = Colors.grey}) {
      return Expanded(
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                color: selected ? Colors.black : Colors.grey,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(fontSize: 12, color: subtitleColor),
            ),
            const SizedBox(height: 8),
            Container(
              height: 2.5,
              width: 55,
              decoration: BoxDecoration(
                color: selected ? teal : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      );
    }

    return Row(
      children: [
        tab('Today', '(No Slot)', true),
        tab('Tomorrow', '(20 Slot)', false, subtitleColor: Color(0xFF2F80ED)),
        tab('17 Oct', '(10 Slot)', false),
      ],
    );
  }

  // ---------------- TIME CHIPS ----------------
  Widget _buildTimeChips() {
    final times = ['06:00 - 06:30', '06:30 - 07:00', '07:00 - 07:30'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: times.map((time) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFE0F2F1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                time,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
