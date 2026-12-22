import '../../../../services/api/api_response_model.dart';
import '../repositories/auth_repository.dart';

class SignInUseCase {
  final AuthRepository repository;

  SignInUseCase(this.repository);

  Future<ApiResponseModel> call({required String email, required String password}) {
    return repository.signIn(email: email, password: password);
  }
}
