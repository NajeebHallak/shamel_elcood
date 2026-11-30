class SignUpModel {
  final String userName;
  final String email;
  final String password;
  final String confirmPassword;
  final String fullName;
  final String? phone;

  SignUpModel({
    required this.userName,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.fullName,
    this.phone,
  });

  Map<String, dynamic> toJson() {
    final nameParts = fullName.trim().split(' ');
    final firstName = nameParts.isNotEmpty ? nameParts.first : userName;
    final lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

    return {
      'email': email,
      'username': userName,
      'password': password,
      'name': {'firstname': firstName, 'lastname': lastName},
      'address': {
        'city': 'Damascus',
        'street': 'Main Street',
        'number': 1,
        'zipcode': '12345',
        'geolocation': {'lat': '33.5138', 'long': '36.2765'},
      },
      'phone': phone ?? '0912345678',
    };
  }
}
