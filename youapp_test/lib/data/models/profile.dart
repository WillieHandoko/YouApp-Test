class ProfileModel {
  final String? id;
  final String? displayName;
  final String? gender; // Male/Female/Other
  final DateTime? birthday;
  final String? westernZodiac; // Virgo etc
  final String? chineseZodiac; // Pig etc
  final double? heightCm;
  final double? weightKg;
  final List<String> interests;
  final String? avatarUrl;
  final String? bannerUrl;

  ProfileModel({
    this.id,
    this.displayName,
    this.gender,
    this.birthday,
    this.westernZodiac,
    this.chineseZodiac,
    this.heightCm,
    this.weightKg,
    this.interests = const [],
    this.avatarUrl,
    this.bannerUrl,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> j) => ProfileModel(
    id: j['_id']?.toString() ?? j['id']?.toString(),
    displayName: j['displayName'],
    gender: j['gender'],
    birthday: j['birthday'] != null ? DateTime.parse(j['birthday']) : null,
    westernZodiac: j['westernZodiac'],
    chineseZodiac: j['chineseZodiac'],
    heightCm: j['heightCm'] is num ? (j['heightCm'] as num).toDouble() : null,
    weightKg: j['weightKg'] is num ? (j['weightKg'] as num).toDouble() : null,
    interests: (j['interests'] as List?)?.cast<String>() ?? const [],
    avatarUrl: j['avatarUrl'],
    bannerUrl: j['bannerUrl'],
  );

  Map<String, dynamic> toCreateUpdateBody() => {
    if (displayName != null) 'displayName': displayName,
    if (gender != null) 'gender': gender,
    if (birthday != null) 'birthday': birthday!.toIso8601String(),
    if (heightCm != null) 'heightCm': heightCm,
    if (weightKg != null) 'weightKg': weightKg,
    if (interests.isNotEmpty) 'interests': interests,
  };
}