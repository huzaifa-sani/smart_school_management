import '../../../../config/api/api_end_point.dart';
import '../../../../services/api/api_client.dart';
import '../../../../services/api/api_response_model.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient apiClient;

  AuthRepositoryImpl(this.apiClient);

  @override
  Future<ApiResponseModel> signIn({required String email, required String password}) async {
    final Map<String, String> body = {
      'email': email,
      'password': password,
    };
    return await apiClient.post(ApiEndPoint.signIn, body: body);
  }
}
