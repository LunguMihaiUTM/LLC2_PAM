import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import '../models/models.dart';

class HomeController extends GetxController {
  final isLoading = true.obs;
  final medicineFeed = Rxn<MedicineFeed>();
  final error = Rxn<String>();

  final searchQuery = ''.obs;
  final filteredSpecialists = <Specialist>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadMedicineFeed();
    ever(searchQuery, (_) => filterSpecialists());
  }

  Future<void> loadMedicineFeed() async {
    try {
      isLoading.value = true;
      error.value = null;

      final String response =
      await rootBundle.loadString('assets/data/medicine_feed.json');
      final data = await json.decode(response);

      medicineFeed.value = MedicineFeed.fromJson(data);
      filteredSpecialists.value = medicineFeed.value?.specialists ?? [];
    } catch (e) {
      error.value = 'Failed to load data: $e';
      print('Error loading medicine feed: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void filterSpecialists() {
    if (searchQuery.value.isEmpty) {
      filteredSpecialists.value = medicineFeed.value?.specialists ?? [];
    } else {
      final query = searchQuery.value.toLowerCase();
      filteredSpecialists.value = medicineFeed.value?.specialists
          .where((specialist) =>
      specialist.name.toLowerCase().contains(query) ||
          specialist.speciality.toLowerCase().contains(query))
          .toList() ??
          [];
    }
  }
}
