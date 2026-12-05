class RealNameStatus {
  final bool required;
  final bool verified;
  final String? realName;
  final String? idNumberMask;
  final int? verifiedAt;

  const RealNameStatus({
    required this.required,
    required this.verified,
    this.realName,
    this.idNumberMask,
    this.verifiedAt,
  });

  factory RealNameStatus.fromJson(Map<String, dynamic> json) {
    return RealNameStatus(
      required: json['required'] == true,
      verified: json['verified'] == true,
      realName: json['real_name'] as String?,
      idNumberMask: json['id_number_mask'] as String?,
      verifiedAt: json['verified_at'] is int
          ? json['verified_at'] as int
          : int.tryParse('${json['verified_at'] ?? ''}'),
    );
  }
}

class RealNamePreconsultResult {
  final String? authUrl;
  final String? verifyId;
  final bool verified;
  final String? message;

  const RealNamePreconsultResult({
    this.authUrl,
    this.verifyId,
    this.verified = false,
    this.message,
  });

  factory RealNamePreconsultResult.fromJson(Map<String, dynamic> json) {
    return RealNamePreconsultResult(
      authUrl: (json['auth_url'] ?? json['certify_url']) as String?,
      verifyId: json['verify_id'] as String?,
      verified: json['verified'] == true,
      message: json['message'] as String?,
    );
  }
}
