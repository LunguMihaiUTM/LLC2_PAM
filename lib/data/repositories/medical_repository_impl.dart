import 'package:dartz/dartz.dart';
import '../../domain/entities/all_entities.dart';
import '../../domain/repositories/medical_repository.dart';
import '../../core/errors/failures.dart';
import '../datasources/medical_remote_datasource.dart';

class MedicalRepositoryImpl implements MedicalRepository {
  final MedicalRemoteDataSource remoteDataSource;

  MedicalRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, MedicineFeedEntity>> getMedicineFeed() async {
    try {
      final medicineFeed = await remoteDataSource.getMedicineFeed();
      return Right(medicineFeed);
    } on Exception catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('NetworkException')) {
        return const Left(
            NetworkFailure('No internet connection. Please check your network.'));
      } else if (e.toString().contains('TimeoutException')) {
        return const Left(
            NetworkFailure('Connection timeout. Please try again.'));
      } else if (e.toString().contains('Failed to load')) {
        return Left(ServerFailure(e.toString()));
      } else {
        return Left(UnknownFailure('An unexpected error occurred: $e'));
      }
    }
  }

  @override
  Future<Either<Failure, DoctorDetailsEntity>> getDoctorDetails() async {
    try {
      final doctorDetails = await remoteDataSource.getDoctorDetails();
      return Right(doctorDetails);
    } on Exception catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('NetworkException')) {
        return const Left(
            NetworkFailure('No internet connection. Please check your network.'));
      } else if (e.toString().contains('TimeoutException')) {
        return const Left(
            NetworkFailure('Connection timeout. Please try again.'));
      } else if (e.toString().contains('Failed to load')) {
        return Left(ServerFailure(e.toString()));
      } else {
        return Left(UnknownFailure('An unexpected error occurred: $e'));
      }
    }
  }
}