class UserModel {
  String name;
  String email;
  String phone;
  String address;
  String medicalHistory;

  UserModel({
    this.name = '',
    this.email = '',
    this.phone = '',
    this.address = '',
    this.medicalHistory = '',
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? address,
    String? medicalHistory,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      medicalHistory: medicalHistory ?? this.medicalHistory,
    );
  }
}
