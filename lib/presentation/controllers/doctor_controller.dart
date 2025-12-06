import 'package:get/get.dart';
import '../../domain/entities/all_entities.dart';
import '../../domain/usecases/usecases.dart';

class DoctorController extends GetxController {
  final GetDoctorDetailsUseCase getDoctorDetailsUseCase;

  DoctorController({required this.getDoctorDetailsUseCase});

  final isLoading = true.obs;
  final doctorDetails = Rxn<DoctorDetailsEntity>();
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

      final result = await getDoctorDetailsUseCase();

      result.fold(
            (failure) {
          error.value = failure.message;
          print('Error loading doctor details: ${failure.message}');
        },
            (details) {
          doctorDetails.value = details;
          isFavorite.value = details.doctor.isFavorite;
        },
      );
    } catch (e) {
      error.value = 'Unexpected error: $e';
      print('Error loading doctor details: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void toggleFavorite() {
    isFavorite.toggle();
  }
}