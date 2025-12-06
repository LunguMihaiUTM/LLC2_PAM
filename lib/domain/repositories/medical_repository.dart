import 'package:dartz/dartz.dart';
import '../entities/all_entities.dart';
import '../../core/errors/failures.dart';

abstract class MedicalRepository {
  Future<Either<Failure, MedicineFeedEntity>> getMedicineFeed();
  Future<Either<Failure, DoctorDetailsEntity>> getDoctorDetails();
}