import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import '../models/models.dart';

class DoctorController extends GetxController {
  final isLoading = true.obs;
  final doctorDetails = Rxn<DoctorDetails>();
  final error = Rxn<String>();
  final isFavorite = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadDoctorDetails();
  }

  Future<void> loadDoctorDetails() async {
    try {
      isLoading.value = true;
      error.value = null;

      // Load JSON from assets
      final String response =
          await rootBundle.loadString('assets/data/doctor_details.json');
      final data = await json.decode(response);

      doctorDetails.value = DoctorDetails.fromJson(data);
      isFavorite.value = doctorDetails.value?.doctor.isFavorite ?? false;
    } catch (e) {
      error.value = 'Failed to load doctor details: $e';
      print('Error loading doctor details: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void toggleFavorite() {
    isFavorite.toggle();
  }
}
