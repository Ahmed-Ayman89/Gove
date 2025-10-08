import 'package:dio/dio.dart';

class AuthRepository {
  final Dio dio;

  AuthRepository(this.dio) {
    dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    ));
  }

  Future<Response> checkEmail(String email) async {
    print("📨 [Repository] Sending checkEmail request to API...");
    try {
      final response = await dio.post(
        'http://192.99.33.197:9999/api/v1/auth/check-email',
        data: {'email': email},
        options: Options(
          followRedirects: true,
          maxRedirects: 5,
          validateStatus: (status) => status! < 500,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      print("✅ [Repository] checkEmail Response: ${response.statusCode}");
      print("Body: ${response.data}");
      return response;
    } on DioException catch (e) {
      print("❌ [Repository] DioException: ${e.message}");
      if (e.response != null) {
        print("Error response: ${e.response?.data}");
        return e.response!;
      }

      return Response(
        requestOptions: RequestOptions(path: ''),
        statusCode: 500,
        data: {'message': 'Network error: ${e.message}'},
      );
    }
  }

  Future<Response> login(String email, String password) async {
    print("📨 [Repository] Sending login request to API...");
    try {
      final response = await dio.post(
        'http://192.99.33.197:9999/api/v1/auth/login',
        data: {'email': email, 'password': password},
        options: Options(
          followRedirects: true,
          maxRedirects: 5,
          validateStatus: (status) => status! < 500,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      print("✅ [Repository] login Response: ${response.statusCode}");
      print("Body: ${response.data}");
      return response;
    } on DioException catch (e) {
      print("❌ [Repository] DioException: ${e.message}");
      if (e.response != null) {
        print("Error response: ${e.response?.data}");
        return e.response!;
      }

      return Response(
        requestOptions: RequestOptions(path: ''),
        statusCode: 500,
        data: {'message': 'Network error: ${e.message}'},
      );
    }
  }
}
