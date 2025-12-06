import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/doctor_info_widget.dart';
import '../widgets/appointment_widget.dart';
import '../widgets/timing_location_widget.dart';
import '../controllers/doctor_controller.dart';

class DoctorDetailsScreen extends StatelessWidget {
  const DoctorDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DoctorController controller = Get.find<DoctorController>();

    return Scaffold(
      body: SafeArea(
        child: Obx(
              () {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.error.value != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 60, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      'Error: ${controller.error.value}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => controller.loadDoctorDetails(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            final details = controller.doctorDetails.value;
            if (details == null) {
              return const Center(child: Text('No data available'));
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAppBar(context, controller),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const DoctorInfoWidget(),
                        const SizedBox(height: 20),
                        _buildTabs(details.tabs),
                        const SizedBox(height: 20),
                        const AppointmentWidget(),
                        const SizedBox(height: 20),
                        const TimingLocationWidget(),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, DoctorController controller) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
          const SizedBox(width: 8),
          const Text(
            'Cardiologist',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          Obx(
                () => IconButton(
              icon: Icon(
                controller.isFavorite.value ? Icons.star : Icons.star_border,
                color:
                controller.isFavorite.value ? Colors.amber : Colors.grey,
              ),
              onPressed: () => controller.toggleFavorite(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildTabs(List<String> tabs) {
    return Row(
      children: tabs.asMap().entries.map((entry) {
        int index = entry.key;
        String tab = entry.value;
        bool isFirst = index == 0;

        return Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              border: isFirst
                  ? const Border(
                  bottom: BorderSide(color: Colors.teal, width: 2))
                  : null,
            ),
            child: Text(
              tab,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: isFirst ? FontWeight.bold : FontWeight.normal,
                color: isFirst ? Colors.teal : Colors.grey,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}