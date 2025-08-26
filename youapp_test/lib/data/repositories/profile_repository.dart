import 'package:dio/dio.dart';
import '../models/profile.dart';
import '../../core/network/dio_client.dart';

class ProfileRepository {
  final Dio _dio;
  ProfileRepository(DioClient c) : _dio = c.dio;

  Future<ProfileModel> getMyProfile() async {
    final r = await _dio.post('/api/getProfile');
    return ProfileModel.fromJson(r.data as Map<String, dynamic>);
  }

  Future<ProfileModel> createProfile(ProfileModel p) async {
    final r = await _dio.post('/api/createProfile', data: p.toCreateUpdateBody());
    return ProfileModel.fromJson(r.data as Map<String, dynamic>);
  }

  Future<ProfileModel> updateProfile(ProfileModel p) async {
    final r = await _dio.put('/api/updateProfile', data: p.toCreateUpdateBody());
    return ProfileModel.fromJson(r.data as Map<String, dynamic>);
  }
}