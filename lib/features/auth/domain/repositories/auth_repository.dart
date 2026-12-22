import '../../../../services/api/api_response_model.dart';

abstract class AuthRepository {
  Future<ApiResponseModel> signIn({required String email, required String password});
}
