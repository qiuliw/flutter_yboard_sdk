import '../../../api/interfaces/real_name_api.dart';
import '../../../api/models/real_name_model.dart';
import '../../../core/exceptions/xboard_exceptions.dart';
import '../../../core/http/http_service.dart';
import '../../../core/models/api_response.dart';

class XBoardRealNameApi implements RealNameApi {
  final HttpService _httpService;

  XBoardRealNameApi(this._httpService);

  @override
  Future<RealNameStatus> getStatus() async {
    try {
      final result = await _httpService.getRequest('/api/v1/user/realName/status');
      final response = ApiResponse.fromJson(
        result,
        (json) => RealNameStatus.fromJson(json as Map<String, dynamic>),
      );
      if (!response.success || response.data == null) {
        throw ApiException(response.message ?? '获取实名状态失败');
      }
      return response.data!;
    } catch (e) {
      if (e is XBoardException) rethrow;
      throw ApiException('获取实名状态失败: $e');
    }
  }

  @override
  Future<RealNamePreconsultResult> preconsult({
    required String realName,
    required String certNo,
  }) async {
    try {
      final result = await _httpService.postRequest(
        '/api/v1/user/realName/preconsult',
        {'real_name': realName, 'cert_no': certNo},
      );
      final response = ApiResponse.fromJson(
        result,
        (json) => RealNamePreconsultResult.fromJson(
          json is Map<String, dynamic> ? json : <String, dynamic>{},
        ),
      );
      if (!response.success) {
        throw ApiException(response.message ?? '发起实名失败');
      }
      return response.data ?? const RealNamePreconsultResult();
    } catch (e) {
      if (e is XBoardException) rethrow;
      throw ApiException('发起实名失败: $e');
    }
  }
}
