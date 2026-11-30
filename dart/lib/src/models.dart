/// Response models for the URL Encoder/Decoder API.

/// API Response wrapper.
class UrlencodeResponse {
  final String status;
  final dynamic error;
  final UrlencodeData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UrlencodeResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UrlencodeResponse.fromJson(Map<String, dynamic> json) => UrlencodeResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UrlencodeData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the URL Encoder/Decoder API.

class UrlencodeData {
  String? action;
  String? original;
  String? encoded;
  num? length;

  UrlencodeData({
    this.action,
    this.original,
    this.encoded,
    this.length,
  });

  factory UrlencodeData.fromJson(Map<String, dynamic> json) => UrlencodeData(
      action: json['action'],
      original: json['original'],
      encoded: json['encoded'],
      length: json['length'],
    );
}

class UrlencodeRequest {
  String text;
  String? action;

  UrlencodeRequest({
    required this.text,
    this.action,
  });

  Map<String, dynamic> toJson() => {
      'text': text,
      if (action != null) 'action': action,
    };
}
