import '../../../../services/api/api_response_model.dart';
import '../../../../services/api/multipart_helper.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<ApiResponseModel> call({
    required Map<String, String> body,
    required List<MultipartFileItem> files,
  }) {
    return repository.updateProfile(body: body, files: files);
  }
}
