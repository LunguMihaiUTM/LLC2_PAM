import 'package:flutter/material.dart';
import '../../domain/entities/all_entities.dart';

class SpecialityCard extends StatelessWidget {
  final SpecialityEntity speciality;
  final bool isSmall;

  const SpecialityCard({
    super.key,
    required this.speciality,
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
            SizedBox(
              height: 36,
              width: 36,
              child: Image.network(
                speciality.icon,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.medical_services,
                      size: 36, color: Color(0xFF009688));
                },
              ),
            ),
            const SizedBox(height: 8),
            Text(speciality.name,
                style:
                const TextStyle(fontSize: 13, color: Color(0xFF37474F))),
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
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Image.network(
              speciality.icon,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.medical_services,
                    size: 32, color: Color(0xFF009688));
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 100,
          child: Text(
            speciality.name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF37474F),
                fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}