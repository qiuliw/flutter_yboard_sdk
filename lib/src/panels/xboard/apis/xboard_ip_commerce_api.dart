import '../../../api/interfaces/ip_commerce_api.dart';
import '../../../api/models/ip_commerce_model.dart';
import '../../../core/exceptions/xboard_exceptions.dart';
import '../../../core/http/http_service.dart';
import '../../../core/models/api_response.dart';

class XBoardIpCommerceApi implements IpCommerceApi {
  final HttpService _httpService;

  XBoardIpCommerceApi(this._httpService);

  @override
  Future<List<IpOffer>> getOffers() async {
    try {
      final result = await _httpService.getRequest('/api/v1/user/ip-offers');
      final response = ApiResponse.fromJson(result, (json) {
        if (json is! List) return <IpOffer>[];
        return json
            .whereType<Map>()
            .map((e) => IpOffer.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      });
      return response.data ?? [];
    } catch (e) {
      if (e is XBoardException) rethrow;
      throw ApiException('获取 IP 报价失败: $e');
    }
  }

  @override
  Future<List<IpResource>> getResources() async {
    try {
      final result = await _httpService.getRequest('/api/v1/user/ip-resources');
      final response = ApiResponse.fromJson(result, (json) {
        if (json is! List) return <IpResource>[];
        return json
            .whereType<Map>()
            .map((e) => IpResource.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      });
      return response.data ?? [];
    } catch (e) {
      if (e is XBoardException) rethrow;
      throw ApiException('获取 IP 资源失败: $e');
    }
  }

  @override
  Future<List<IpPurchase>> getPurchases() async {
    final result = await _httpService.getRequest('/api/v1/user/ip-requests');
    final response = ApiResponse.fromJson(
      result,
      (json) => (json as List)
          .map(
            (row) => IpPurchase.fromJson(Map<String, dynamic>.from(row as Map)),
          )
          .toList(),
    );
    if (!response.success || response.data == null) {
      throw ApiException(response.message ?? '获取独享 IP 订单失败');
    }
    return response.data!;
  }

  @override
  Future<IpOrderResult> createOrder({
    required String offerId,
    String? period,
  }) async {
    try {
      final body = <String, dynamic>{'offer_id': offerId};
      if (period != null) body['period'] = period;
      final result = await _httpService.postRequest(
        '/api/v1/user/ip-orders',
        body,
      );
      final response = ApiResponse.fromJson(
        result,
        (json) => IpOrderResult.fromJson(
          json is Map<String, dynamic>
              ? json
              : Map<String, dynamic>.from(json as Map),
        ),
      );
      if (!response.success || response.data == null) {
        throw ApiException(response.message ?? '创建 IP 订单失败');
      }
      return response.data!;
    } catch (e) {
      if (e is XBoardException) rethrow;
      throw ApiException('创建 IP 订单失败: $e');
    }
  }
}
