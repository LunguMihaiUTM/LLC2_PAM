import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/all_models.dart';
import '../../core/constants/api_constants.dart';

abstract class MedicalRemoteDataSource {
  Future<MedicineFeedModel> getMedicineFeed();
  Future<DoctorDetailsModel> getDoctorDetails();
}

class MedicalRemoteDataSourceImpl implements MedicalRemoteDataSource {
  final http.Client client;

  MedicalRemoteDataSourceImpl({required this.client});

  @override
  Future<MedicineFeedModel> getMedicineFeed() async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.feedUrl),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return MedicineFeedModel.fromJson(jsonData);
      } else {
        throw Exception('Failed to load medicine feed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching medicine feed: $e');
    }
  }

  @override
  Future<DoctorDetailsModel> getDoctorDetails() async {
    try {
      final response = await client.get(
        Uri.parse(ApiConstants.detailsUrl),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return DoctorDetailsModel.fromJson(jsonData);
      } else {
        throw Exception('Failed to load doctor details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching doctor details: $e');
    }
  }
}