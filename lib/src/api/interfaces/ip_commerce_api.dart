import '../models/ip_commerce_model.dart';

abstract class IpCommerceApi {
  Future<List<IpOffer>> getOffers();
  Future<List<IpResource>> getResources();
  Future<List<IpPurchase>> getPurchases();
  Future<IpOrderResult> createOrder({required String offerId, String? period});
}
