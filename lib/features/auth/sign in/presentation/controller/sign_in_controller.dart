import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled/utils/app_snackbar.dart';
import '../../../../../config/route/app_routes.dart';
import '../../../../../services/api/api_client.dart';
import '../../../../../services/api/api_service.dart';
import '../../../../../services/storage/storage_services.dart';
import '../../../data/repositories/auth_repository_impl.dart';
import '../../../domain/usecases/sign_in_use_case.dart';

class SignInController extends GetxController {
  /// Sign in Button Loading variable
  bool isLoading = false;

  /// email and password Controller here
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // SOLID: Dependency Inversion - depending on UseCase abstraction / repository
  late final SignInUseCase _signInUseCase;

  SignInController() {
    final ApiClient apiClient = DioApiClient();
    final authRepo = AuthRepositoryImpl(apiClient);
    _signInUseCase = SignInUseCase(authRepo);
  }

  /// Sign in Api call here
  Future<void> signInUser() async {
    if (isLoading) return;

    try {
      isLoading = true;
      update();

      final response = await _signInUseCase(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data['data'] ?? '';
        LocalStorage.saveToken(data['accessToken'] ?? '');
        LocalStorage.saveRefreshToken(data['refreshToken'] ?? '');
        LocalStorage.saveUser(data['user'] ?? '');

        /// clear
        emailController.clear();
        passwordController.clear();

        /// navigate
        Get.offAllNamed(AppRoutes.profile);
      } else {
        AppSnackbar.error(
          title: response.statusCode.toString(),
          message: response.message,
        );
      }
    } catch (e) {
      AppSnackbar.error(title: 'Error', message: e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
