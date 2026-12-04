class IpOffer {
  final String id;
  final String name;
  final String? description;
  final String? region;
  final String? country;
  final String? city;
  final int days;
  final int priceCents;
  final int? planId;

  const IpOffer({
    required this.id,
    required this.name,
    this.description,
    this.region,
    this.country,
    this.city,
    required this.days,
    required this.priceCents,
    this.planId,
  });

  factory IpOffer.fromJson(Map<String, dynamic> json) {
    return IpOffer(
      id: '${json['id']}',
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      region: json['region'] as String?,
      country: json['country'] as String?,
      city: json['city'] as String?,
      days:
          (json['days'] as num?)?.toInt() ??
          (json['duration_days'] as num?)?.toInt() ??
          30,
      priceCents: (json['price_cents'] as num?)?.toInt() ?? 0,
      planId: (json['plan_id'] as num?)?.toInt(),
    );
  }

  String get locationLabel {
    final parts = [
      country,
      city,
    ].whereType<String>().where((e) => e.isNotEmpty);
    if (parts.isNotEmpty) return parts.join(' · ');
    return region ?? '全球';
  }

  String get priceLabel => '¥${(priceCents / 100).toStringAsFixed(2)}';
}

class IpResource {
  final String id;
  final String? publicIp;
  final String status;
  final String? offerId;
  final String? country;
  final String? city;
  final DateTime? expiresAt;

  const IpResource({
    required this.id,
    this.publicIp,
    required this.status,
    this.offerId,
    this.country,
    this.city,
    this.expiresAt,
  });

  factory IpResource.fromJson(Map<String, dynamic> json) {
    return IpResource(
      id: '${json['id']}',
      publicIp: json['public_ip'] as String?,
      status: json['status'] as String? ?? 'unknown',
      offerId: json['offer_id']?.toString(),
      country: json['country'] as String?,
      city: json['city'] as String?,
      expiresAt: DateTime.tryParse(json['expires_at']?.toString() ?? ''),
    );
  }
}

class IpOrderResult {
  final String requestId;
  final String tradeNo;
  final int amountCents;
  final int? planId;
  final String? period;
  final String? country;
  final String? city;
  final int? days;

  const IpOrderResult({
    required this.requestId,
    required this.tradeNo,
    required this.amountCents,
    this.planId,
    this.period,
    this.country,
    this.city,
    this.days,
  });

  factory IpOrderResult.fromJson(Map<String, dynamic> json) {
    return IpOrderResult(
      requestId: '${json['request_id']}',
      tradeNo: '${json['trade_no']}',
      amountCents: (json['amount_cents'] as num?)?.toInt() ?? 0,
      planId: (json['plan_id'] as num?)?.toInt(),
      period: json['period'] as String?,
      country: json['country'] as String?,
      city: json['city'] as String?,
      days: (json['days'] as num?)?.toInt(),
    );
  }
}

class IpPurchase {
  final String id;
  final String? offerId;
  final String? resourceId;
  final String? tradeNo;
  final String status;
  final String? city;
  final String? country;

  const IpPurchase({
    required this.id,
    required this.status,
    this.offerId,
    this.resourceId,
    this.tradeNo,
    this.city,
    this.country,
  });

  factory IpPurchase.fromJson(Map<String, dynamic> json) => IpPurchase(
    id: json['id'].toString(),
    status: json['status'] as String? ?? 'unknown',
    offerId: json['offer_id']?.toString(),
    resourceId: json['resource_id']?.toString(),
    tradeNo: json['trade_no'] as String?,
    city: json['city'] as String?,
    country: json['country'] as String?,
  );
}
