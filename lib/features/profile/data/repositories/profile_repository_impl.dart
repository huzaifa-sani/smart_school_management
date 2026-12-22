import '../../../../config/api/api_end_point.dart';
import '../../../../services/api/api_client.dart';
import '../../../../services/api/api_response_model.dart';
import '../../../../services/api/multipart_helper.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ApiClient apiClient;

  ProfileRepositoryImpl(this.apiClient);

  @override
  Future<ApiResponseModel> updateProfile({
    required Map<String, String> body,
    required List<MultipartFileItem> files,
  }) async {
    return await apiClient.multipart(
      url: ApiEndPoint.user,
      body: body,
      files: files,
    );
  }
}
