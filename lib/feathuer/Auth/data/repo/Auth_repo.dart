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
    try {
      final response = await dio.post(
        'http://192.99.33.197:9999/api/v1/Auth/check-email/',
        data: {'email': email},
        options: Options(
          followRedirects: true,
          maxRedirects: 5,
          validateStatus: (status) {
            return status! < 500;
          },
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      return response;
    } on DioException catch (e) {
      if (e.response != null) {
        return e.response!;
      }

      return Response(
        requestOptions: RequestOptions(path: ''),
        statusCode: 500,
        data: {'message': 'Network error: ${e.message}'},
      );
    }
  }

  // login
  Future<Response> login(String email, String password) async {
    try {
      final response = await dio.post(
        'http://192.99.33.197:9999/api/v1/Auth/login/',
        data: {
          'email': email,
          'password': password,
        },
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
      return response;
    } on DioException catch (e) {
      if (e.response != null) {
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
