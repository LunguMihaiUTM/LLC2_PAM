import 'package:dartz/dartz.dart';
import '../entities/all_entities.dart';
import '../repositories/medical_repository.dart';
import '../../core/errors/failures.dart';

// ========== Get Medicine Feed Use Case ==========
class GetMedicineFeedUseCase {
  final MedicalRepository repository;

  GetMedicineFeedUseCase(this.repository);

  Future<Either<Failure, MedicineFeedEntity>> call() async {
    return await repository.getMedicineFeed();
  }
}

// ========== Get Doctor Details Use Case ==========
class GetDoctorDetailsUseCase {
  final MedicalRepository repository;

  GetDoctorDetailsUseCase(this.repository);

  Future<Either<Failure, DoctorDetailsEntity>> call() async {
    return await repository.getDoctorDetails();
  }
}