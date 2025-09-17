class LoginModel {
  final String phoneNumber;
  final String password;

  LoginModel({required this.phoneNumber, required this.password});

  Map<String, dynamic> toJson() => {
    'phone_number': phoneNumber,
    'password': password,
  };
}

class TokenModel {
  final String access;
  final String refresh;
  final int userId;
  final String phoneNumber;
  final String userRole;

  TokenModel(
    this.phoneNumber,
    this.userRole, {
    required this.access,
    required this.refresh,
    required this.userId,
  });

  factory TokenModel.fromJson(Map<String, dynamic> json) {
    return TokenModel(
      json['phone_number'] as String,
      json['user_role'] as String,
      access: json['access'] as String,
      refresh: json['refresh'] as String,
      userId: json['user_id'] as int,
    );
  }
  Map<String, dynamic> toJson() {
    return {"access_token": access, "refresh_token": refresh};
  }
}

class VerifyOtpModel {
  final String phoneNumber;
  final String otp;
  final String purpose; // 'password_reset' أو 'phone_verification'

  VerifyOtpModel({
    required this.phoneNumber,
    required this.otp,
    required this.purpose,
  });

  Map<String, dynamic> toJson() => {
    'phone_number': phoneNumber,
    'otp_code': otp,
    'purpose': purpose,
  };
}

class TeacherModel {
  final int? id;
  final String? phoneNumber;
  final String? firstName;
  final String? lastName;

  final RoleInfo? roleinfo;
  final String? specialization;

  final bool? isActive;
  final bool? isStaff;
  final bool? isSuperuser;
  final bool? isPhoneVerified;
  final String? lastLogin;
  final String? fullName;
  final List<Availability>? availability;

  TeacherModel({
    this.id,
    this.phoneNumber,
    this.firstName,
    this.lastName,
    this.specialization,
    this.isActive,
    this.isStaff,
    this.isSuperuser,
    this.isPhoneVerified,
    this.lastLogin,
    this.fullName,
    this.availability,
    this.roleinfo,
  });

  factory TeacherModel.fromJson(Map<String, dynamic> json) {
    final roleInfoJson = json['role_info'] ?? json; 
  
  List<Availability>? availabilityList;
  if (roleInfoJson['availability'] != null) {
    availabilityList = (roleInfoJson['availability'] as List)
        .map((e) => Availability.fromJson(e))
        .toList();
  }

    return TeacherModel(
      id: json['id'] ?? 0,
      phoneNumber: json['phone_number'] ?? "غير متوفر",
      firstName: json['first_name'] ?? "غير متوفر",
      lastName: json['last_name'] ?? "غير متوفر",
      isActive: json['is_active'] ?? false,
      isStaff: json['is_staff'] ?? false,
      isSuperuser: json['is_superuser'] ?? false,
      isPhoneVerified: json['is_phone_verified'] ?? false,
      lastLogin: json['last_login']?.toString() ?? "غير متوفر",
      fullName: json['get_full_name'] ?? "غير متوفر",
    
       availability: availabilityList,
      roleinfo: roleInfoJson != null
          ? RoleInfo.fromJson(roleInfoJson)
          : RoleInfo(
              address: json['address'] ?? "غير متوفر",
              specialization: null,
              availability: availabilityList,
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phone_number': phoneNumber,
      'first_name': firstName ?? "",
      'last_name': lastName ?? "",
      if (roleinfo != null) 'address': roleinfo?.address,

      'is_active': isActive,
      'is_staff': isStaff ?? false,
      'is_superuser': isSuperuser ?? false,
      'is_phone_verified': isPhoneVerified ?? false,
      'last_login': lastLogin ?? "",
      'get_full_name': fullName,
  if (availability != null)
        'availability': availability!.map((e) => e.toJson()).toList(),    };
  }

  TeacherModel copyWith({
    int? id,
    String? phoneNumber,
    String? firstName,
    String? lastName,
    String? address,
    bool? isActive,
    bool? isStaff,
    bool? isSuperuser,
    bool? isPhoneVerified,
    String? lastLogin,
    String? fullName,
    List<Availability>? availability,
    RoleInfo? roleinfo,
  }) {
    return TeacherModel(
      id: id ?? this.id,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,

      isActive: isActive ?? this.isActive,
      isStaff: isStaff ?? this.isStaff,
      isSuperuser: isSuperuser ?? this.isSuperuser,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      lastLogin: lastLogin ?? this.lastLogin,
      fullName: fullName ?? this.fullName,
      availability: availability ?? this.availability,
      roleinfo: roleinfo ?? this.roleinfo?.copyWith(
      address: roleinfo?.address ?? this.roleinfo?.address,
      specialization: roleinfo?.specialization ?? this.roleinfo?.specialization,
      availability: availability ?? this.roleinfo?.availability,
    ),
    );
  }
}

class Availability {
  final int dayOfWeek;
  final String? dayName;

  Availability({required this.dayOfWeek, this.dayName});

factory Availability.fromJson(Map<String, dynamic> json) {
  return Availability(
    dayOfWeek: json['day_of_week'],
    dayName: json['day_name'], 
  );
}

  Map<String, dynamic> toJson() {
    return {
      'day_of_week': dayOfWeek,
      if (dayName != null && dayName!.isNotEmpty) 'day_name': dayName
    };
  }

 
}

class RoleInfo {
  final String? specialization;
  final String? address;
  final List<Availability>? availability;

  RoleInfo({
    this.specialization,
    required this.address,
    required this.availability,
  });
RoleInfo copyWith({
  String? address,
  String? specialization,
  List<Availability>? availability,
}) {
  return RoleInfo(
    address: address ?? this.address,
    specialization: specialization ?? this.specialization,
    availability: availability ?? this.availability,
  );
}
  factory RoleInfo.fromJson(Map<String, dynamic> json) {
    return RoleInfo(
      address: json["address"],
      specialization: json['specialization'],
      availability: (json['availability'] as List?)
          ?.map((e) => Availability.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "address": address,
      'specialization': specialization,
 if (availability != null) 
        "availability": availability!.map((e) => e.toJson()).toList(),
    };
  }
}
