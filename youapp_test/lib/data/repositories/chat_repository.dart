import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../models/message.dart';

class ChatRepository {
  final Dio _dio;
  ChatRepository(DioClient c) : _dio = c.dio;

  Future<List<MessageModel>> viewMessages({
    required String withUserId,
    String? cursor,
  }) async {
    final r = await _dio.post('/api/viewMessages', data: {
      'withUserId': withUserId,
      if (cursor != null) 'cursor': cursor,
    });
    final list = (r.data['items'] as List).cast<Map<String, dynamic>>();
    return list.map(MessageModel.fromJson).toList();
  }

  Future<void> sendMessage({required String toUserId, required String content}) async {
    await _dio.post('/api/sendMessage', data: {
      'toUserId': toUserId,
      'content': content,
    });
  }
}