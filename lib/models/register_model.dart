class RegisterModel {
  const RegisterModel({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.gender,
    required this.password,
  });

  final String fullName;
  final String email;
  final String phoneNumber;
  final String address;
  final String gender;
  final String password;
}
