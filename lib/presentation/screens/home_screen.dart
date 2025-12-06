import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'doctor_details_screen.dart';
import '../widgets/header_widget.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/speciality_card.dart';
import '../widgets/doctor_card.dart';
import '../controllers/home_controller.dart';
import '../../domain/entities/all_entities.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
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
                      onPressed: () => controller.loadMedicineFeed(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            final feed = controller.medicineFeed.value;
            if (feed == null) {
              return const Center(child: Text('No data available'));
            }

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeaderWidget(),
                    const SizedBox(height: 20),
                    const SearchBarWidget(),
                    const SizedBox(height: 20),
                    _buildQuickActions(context, feed.actions),
                    const SizedBox(height: 30),
                    _buildSpecialities(feed.specialities),
                    const SizedBox(height: 30),
                    _buildSpecialists(context, feed.specialists),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildQuickActions(
      BuildContext context, List<ActionEntity> actions) {
    final w = MediaQuery.of(context).size.width;
    final horizontalPadding = 20.0;
    final spacing = 12.0;
    final avail = w - horizontalPadding * 2;

    final cardW2 = (avail - spacing) / 2;
    final cardW3 = (avail - spacing * 2) / 3;

    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: cardW2,
              child: _buildActionCard(actions[0].title, actions[0].image, 120),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: cardW2,
              child: _buildActionCard(actions[1].title, actions[1].image, 120),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            SizedBox(
              width: cardW3,
              child: _buildActionCard(actions[2].title, actions[2].image, 100),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: cardW3,
              child: _buildActionCard(actions[3].title, actions[3].image, 100),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: cardW3,
              child: _buildActionCard(actions[4].title, actions[4].image, 100),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(String title, String imageUrl, double imageHeight) {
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
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(12)),
            child: SizedBox(
              height: imageHeight,
              width: double.infinity,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.image_not_supported),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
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

  Widget _buildSpecialities(List<SpecialityEntity> specialities) {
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
            children: specialities
                .map((spec) => Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: SpecialityCard(speciality: spec),
            ))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSpecialists(
      BuildContext context, List<SpecialistEntity> specialists) {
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
                imagePath: specialists[0].image,
                name: specialists[0].name,
                speciality: specialists[0].speciality,
                onTap: () {
                  Get.to(() => const DoctorDetailsScreen());
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DoctorCard(
                imagePath: specialists[1].image,
                name: specialists[1].name,
                speciality: specialists[1].speciality,
                onTap: () {
                  Get.to(() => const DoctorDetailsScreen());
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}