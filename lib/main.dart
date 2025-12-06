
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:llc2_pam/utils/no_ssl_override.dart';
import 'screens/home_screen.dart' hide HomeScreen;



import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

// Data
import 'data/datasources/medical_remote_datasource.dart';
import 'data/repositories/medical_repository_impl.dart';

// Domain
import 'domain/repositories/medical_repository.dart';
import 'domain/usecases/usecases.dart';

// Presentation
import 'presentation/controllers/home_controller.dart';
import 'presentation/controllers/doctor_controller.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  HttpOverrides.global = NoSslOverride();

  // Dependency Injection Setup
  _setupDependencies();

  runApp(const MyApp());
}

void _setupDependencies() {
  // External Dependencies
  Get.lazyPut<http.Client>(() => http.Client(), fenix: true);

  // Data Sources
  Get.lazyPut<MedicalRemoteDataSource>(
        () => MedicalRemoteDataSourceImpl(client: Get.find()),
    fenix: true,
  );

  // Repositories
  Get.lazyPut<MedicalRepository>(
        () => MedicalRepositoryImpl(remoteDataSource: Get.find()),
    fenix: true,
  );

  // Use Cases
  Get.lazyPut(() => GetMedicineFeedUseCase(Get.find()), fenix: true);
  Get.lazyPut(() => GetDoctorDetailsUseCase(Get.find()), fenix: true);

  // Controllers
  Get.lazyPut(
        () => HomeController(getMedicineFeedUseCase: Get.find()),
    fenix: true,
  );
  Get.lazyPut(
        () => DoctorController(getDoctorDetailsUseCase: Get.find()),
    fenix: true,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Medical App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}