import 'package:flutter/material.dart';

class TimingLocationWidget extends StatelessWidget {
  const TimingLocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTiming(),
        const SizedBox(height: 20),
        _buildLocation(),
      ],
    );
  }

  // ---------------- TIMING ----------------
  Widget _buildTiming() {
    final timings = [
      {'day': 'Monday', 'time': '09:00 AM - 05:00 PM'},
      {'day': 'Tuesday', 'time': '09:00 AM - 05:00 PM'},
      {'day': 'Wednesday', 'time': '09:00 AM - 05:00 PM'},
      {'day': 'Thursday', 'time': '09:00 AM - 05:00 PM'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Timing',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: timings.map((t) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: _buildTimingCard(t['day']!, t['time']!),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildTimingCard(String day, String time) {
    return Container(
      width: 150,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            day,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          Text(
            time,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // ---------------- LOCATION ----------------
  Widget _buildLocation() {
    final locations = [
      {'area': 'Shahbag', 'hospital': 'BSSMU - Bangabandhu Medical'},
      {'area': 'Boshundhora', 'hospital': 'Evercare Hospital Ltd'},
      {'area': 'Banani', 'hospital': 'Green Life Clinic'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Location',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: locations.map((loc) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: _buildLocationCard(loc['area']!, loc['hospital']!),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildLocationCard(String area, String hospital) {
    return Container(
      width: 180,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            area,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          Text(
            hospital,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
