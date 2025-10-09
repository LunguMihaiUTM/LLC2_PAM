import 'package:flutter/material.dart';

class SpecialityCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSmall;

  const SpecialityCard({
    super.key,
    required this.icon,
    required this.label,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isSmall) {
      return Container(
        height: 100,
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: const Color(0xFF009688)),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF37474F))),
          ],
        ),
      );
    }

    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: const BoxDecoration(
            color: Color(0xFFE0F2F1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 32, color: const Color(0xFF009688)),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 100, // increased from 80 → avoids text wrapping
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis, // prevents breaking to new line
            style: const TextStyle(fontSize: 12, color: Color(0xFF37474F), fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
