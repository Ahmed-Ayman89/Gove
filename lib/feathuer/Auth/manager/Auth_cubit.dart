import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repo/Auth_repo.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;
  AuthCubit(this.repository) : super(AuthInitial());

  // ✅ checkEmail
  Future<void> checkEmail(String email) async {
    emit(AuthLoading());
    print("🔵 Sending checkEmail request with email: $email");

    try {
      final response = await repository.checkEmail(email);

      print("==================== DEBUG (checkEmail) ====================");
      print("Status Code: ${response.statusCode}");
      print("Data Type: ${response.data.runtimeType}");
      print("Data: ${response.data}");
      print("===========================================================");

      final data = response.data;
      String message = '';

      if (data is Map<String, dynamic>) {
        message = data['message']?.toString() ?? '';
      } else if (data is String) {
        message = data;
      } else {
        message = data.toString();
      }

      if (response.statusCode == 307) {
        emit(const AuthError(
            "API configuration error. Please contact support."));
        return;
      }

      if (response.statusCode == 200) {
        emit(const AuthSuccess("Email verified"));
      } else if (response.statusCode == 403 &&
          message == "User is deactivated") {
        emit(const AuthError("Please contact the Super Admin"));
      } else {
        emit(AuthError(message.isNotEmpty ? message : "Email not found"));
      }
    } catch (e) {
      emit(AuthError("Unexpected error: $e"));
    }
  }

  // ✅ login
  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    print(
        "🟢 Sending login request with email: $email and password: $password");

    try {
      final response = await repository.login(email, password);

      print("==================== DEBUG (login) ====================");
      print("Status Code: ${response.statusCode}");
      print("Data Type: ${response.data.runtimeType}");
      print("Data: ${response.data}");
      print("=======================================================");

      final data = response.data;
      final message = (data is Map) ? data['message'] ?? '' : data.toString();

      if (response.statusCode == 200) {
        emit(const AuthSuccess("Login successful"));
      } else {
        emit(AuthError(message.isNotEmpty ? message : "Invalid credentials"));
      }
    } catch (e) {
      emit(AuthError("Unexpected error: $e"));
    }
  }
}
