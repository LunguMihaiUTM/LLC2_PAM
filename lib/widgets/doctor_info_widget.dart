import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/doctor_controller.dart';

class DoctorInfoWidget extends StatelessWidget {
  const DoctorInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final DoctorController controller = Get.find<DoctorController>();

    return Obx(
          () {
        final doctor = controller.doctorDetails.value?.doctor;
        if (doctor == null) {
          return const SizedBox.shrink();
        }

        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(doctor.profileImage),
                  backgroundColor: Colors.grey.shade200,
                  onBackgroundImageError: (exception, stackTrace) {},
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctor.name,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        doctor.speciality,
                        style: const TextStyle(fontSize: 16, color: Color(0xFF009688)),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        doctor.qualification,
                        style: const TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatColumn(
                  icon: Icons.star,
                  value: doctor.rating.toString(),
                  label: 'Rating & Review',
                  color: const Color(0xFFFFBA55),
                ),
                _verticalDivider(),
                _buildStatColumn(
                  icon: Icons.work_outline,
                  value: doctor.yearsOfExperience.toString(),
                  label: 'Years of work',
                ),
                _verticalDivider(),
                _buildStatColumn(
                  icon: Icons.people_outline,
                  value: doctor.patientsTreated.toString(),
                  label: 'No. of patients',
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  static Widget _buildStatColumn({
    required IconData icon,
    required String value,
    required String label,
    Color color = const Color(0xFF009688),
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
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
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
