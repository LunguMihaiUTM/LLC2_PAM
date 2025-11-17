import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/doctor_controller.dart';

class AppointmentWidget extends StatelessWidget {
  const AppointmentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final DoctorController controller = Get.find<DoctorController>();

    return Obx(
          () {
        final appointment = controller.doctorDetails.value?.appointment;
        if (appointment == null) {
          return const SizedBox.shrink();
        }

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
                  color: Color(0xFFE0F2F1),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      appointment.type,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      '${appointment.currency}${appointment.fee}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF009688),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHospitalInfo(appointment),
                    const SizedBox(height: 18),
                    _buildDateTabs(appointment),
                    const SizedBox(height: 18),
                    _buildTimeChips(appointment),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHospitalInfo(appointment) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          appointment.hospital.name,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              appointment.hospital.location,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                '${appointment.hospital.moreClinics.length} More clinic',
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF2F80ED),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          appointment.hospital.waitTime,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildDateTabs(appointment) {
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

    List<Widget> tabs = [];
    for (int i = 0; i < appointment.availableDays.length; i++) {
      final day = appointment.availableDays[i];
      final slotCount = day.slots.length;
      final subtitle = slotCount == 0 ? '(No Slot)' : '(${slotCount} Slot)';
      tabs.add(tab(day.day, subtitle, i == 0,
          subtitleColor: i == 1 ? const Color(0xFF2F80ED) : Colors.grey));
    }

    return Row(children: tabs);
  }

  Widget _buildTimeChips(appointment) {
    // Get slots from first available day with slots
    List<String> times = [];
    for (var day in appointment.availableDays) {
      if (day.slots.isNotEmpty) {
        times = day.slots;
        break;
      }
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: times
            .map((time) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
        })
            .toList(),
      ),
    );
  }
}
