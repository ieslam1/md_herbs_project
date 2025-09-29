class DoctorModel {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String? profileImage;
  final String specialty;
  final int experienceYears;
  final String credentials;
  final double consultationFee;
  final String? bio;
  final String approvalStatus;
  final double rating;
  final int reviewCount;
  final bool isOnline;
  final DateTime createdAt;

  DoctorModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    this.profileImage,
    required this.specialty,
    required this.experienceYears,
    required this.credentials,
    required this.consultationFee,
    this.bio,
    required this.approvalStatus,
    required this.rating,
    required this.reviewCount,
    required this.isOnline,
    required this.createdAt,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['_id'] ?? json['id'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profileImage: json['profileImage'],
      specialty: json['specialty'] ?? '',
      experienceYears: json['experienceYears'] ?? 0,
      credentials: json['credentials'] ?? '',
      consultationFee: (json['consultationFee'] ?? 0.0).toDouble(),
      bio: json['bio'],
      approvalStatus: json['approvalStatus'] ?? 'approved',
      rating: 4.2 + (json['_id']?.hashCode ?? 0) % 8 / 10, // Mock rating
      reviewCount: 15 + (json['_id']?.hashCode ?? 0) % 50, // Mock review count
      isOnline: (json['_id']?.hashCode ?? 0) % 3 == 0, // Mock online status
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  String get initials {
    final names = fullName.split(' ');
    if (names.length >= 2) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    }
    return fullName.isNotEmpty ? fullName[0].toUpperCase() : 'D';
  }

  String get displayExperience {
    if (experienceYears == 1) return '1 year experience';
    return '$experienceYears years experience';
  }

  String get displayRating => rating.toStringAsFixed(1);

  String get consultationFeeText => '\$${consultationFee.toStringAsFixed(0)} JOD';

  bool get isApproved => approvalStatus == 'approved';

  String get avatarImage => profileImage ??
    'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=150&h=150&fit=crop&crop=face';
}