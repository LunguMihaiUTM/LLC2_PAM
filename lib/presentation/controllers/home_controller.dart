import 'package:get/get.dart';
import '../../domain/entities/all_entities.dart';
import '../../domain/usecases/usecases.dart';

class HomeController extends GetxController {
  final GetMedicineFeedUseCase getMedicineFeedUseCase;

  HomeController({required this.getMedicineFeedUseCase});

  final isLoading = true.obs;
  final medicineFeed = Rxn<MedicineFeedEntity>();
  final error = Rxn<String>();

  final searchQuery = ''.obs;
  final filteredSpecialists = <SpecialistEntity>[].obs;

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

      final result = await getMedicineFeedUseCase();

      result.fold(
            (failure) {
          error.value = failure.message;
          print('Error loading medicine feed: ${failure.message}');
        },
            (feed) {
          medicineFeed.value = feed;
          filteredSpecialists.value = feed.specialists;
        },
      );
    } catch (e) {
      error.value = 'Unexpected error: $e';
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