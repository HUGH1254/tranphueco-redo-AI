import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/network/dio_client.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(dioProvider);
});

class AuthRepository {
  final Dio _dio;

  AuthRepository(this._dio);

  Future<String?> login(String phone, String password) async {
    try {
      final formData = FormData.fromMap({
        'Phone': phone,
        'Password': password,
        'TokenDevice': '',
        'DeviceType': '',
      });

      final response = await _dio.post('/Customer/Login', data: formData);

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['Code'] == 200 && data['Data'] != null) {
          final token = data['Data']['Token'];
          if (token != null) {
            // Save token to SharedPreferences
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString('access_token', token);
            return null; // null means success (no error message)
          }
        }
        return data['Message'] ?? 'Đăng nhập thất bại. Vui lòng thử lại.';
      } else {
        return 'Lỗi kết nối máy chủ (${response.statusCode})';
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
         final errorData = e.response?.data;
         if (errorData is Map<String, dynamic> && errorData.containsKey('Message')) {
           return errorData['Message'];
         }
      }
      return 'Lỗi kết nối mạng: ${e.message}';
    } catch (e) {
      return 'Đã xảy ra lỗi: $e';
    }
  }
}
