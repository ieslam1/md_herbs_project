class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String role;
  final String? profileImage;
  final bool isVerified;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? lastLogin;

  // Doctor specific fields
  final String? specialty;
  final int? experienceYears;
  final String? credentials;
  final double? consultationFee;
  final String? bio;
  final String? approvalStatus;

  // Client specific fields
  final DateTime? dateOfBirth;
  final String? gender;
  final Map<String, dynamic>? preferences;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    this.profileImage,
    required this.isVerified,
    required this.isActive,
    required this.createdAt,
    this.lastLogin,
    this.specialty,
    this.experienceYears,
    this.credentials,
    this.consultationFee,
    this.bio,
    this.approvalStatus,
    this.dateOfBirth,
    this.gender,
    this.preferences,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? json['id'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      role: json['role'] ?? 'client',
      profileImage: json['profileImage'],
      isVerified: json['isVerified'] ?? false,
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      lastLogin: json['lastLogin'] != null ? DateTime.parse(json['lastLogin']) : null,
      specialty: json['specialty'],
      experienceYears: json['experienceYears'],
      credentials: json['credentials'],
      consultationFee: json['consultationFee']?.toDouble(),
      bio: json['bio'],
      approvalStatus: json['approvalStatus'],
      dateOfBirth: json['dateOfBirth'] != null ? DateTime.parse(json['dateOfBirth']) : null,
      gender: json['gender'],
      preferences: json['preferences'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role,
      'profileImage': profileImage,
      'isVerified': isVerified,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'lastLogin': lastLogin?.toIso8601String(),
      'specialty': specialty,
      'experienceYears': experienceYears,
      'credentials': credentials,
      'consultationFee': consultationFee,
      'bio': bio,
      'approvalStatus': approvalStatus,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'gender': gender,
      'preferences': preferences,
    };
  }

  bool get isDoctor => role == 'doctor';
  bool get isClient => role == 'client';
  bool get isContentManager => role == 'content_manager';
  bool get isAdmin => role == 'admin';

  String get displayName => fullName;
  String get initials {
    final names = fullName.split(' ');
    if (names.length >= 2) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    }
    return fullName.isNotEmpty ? fullName[0].toUpperCase() : 'U';
  }
}