class UserModel {
  final int? id;
  final String email;
  final String username;
  final String firstName;
  final String lastName;
  final String phone;
  final String city;
  final String street;
  final int number;
  final String zipcode;
  final String lat;
  final String long;

  UserModel({
    this.id,
    required this.email,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.city,
    required this.street,
    required this.number,
    required this.zipcode,
    required this.lat,
    required this.long,
  });

  /// 🔤 الاسم الكامل
  String get fullName => '$firstName $lastName'.trim();

  /// 🏠 الشارع ورقم المبنى مدمجين للعرض
  String get streetAndNumber => '$street, No. $number'.trim();

  /// 🔤 أول حرف من الاسم للأفاتار
  String get firstLetter => firstName.isNotEmpty
      ? firstName[0].toUpperCase()
      : (username.isNotEmpty ? username[0].toUpperCase() : 'U');

  UserModel copyWith({
    int? id,
    String? email,
    String? username,
    String? firstName,
    String? lastName,
    String? phone,
    String? city,
    String? street,
    int? number,
    String? zipcode,
    String? lat,
    String? long,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      username: username ?? this.username,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      city: city ?? this.city,
      street: street ?? this.street,
      number: number ?? this.number,
      zipcode: zipcode ?? this.zipcode,
      lat: lat ?? this.lat,
      long: long ?? this.long,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final nameMap = json['name'] as Map<String, dynamic>? ?? {};
    final addressMap = json['address'] as Map<String, dynamic>? ?? {};
    final geoMap = addressMap['geolocation'] as Map<String, dynamic>? ?? {};

    return UserModel(
      id: json['id'] as int?,
      email: json['email']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      firstName: nameMap['firstname']?.toString() ?? '',
      lastName: nameMap['lastname']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      city: addressMap['city']?.toString() ?? '',
      street: addressMap['street']?.toString() ?? '',
      number: addressMap['number'] is int
          ? addressMap['number'] as int
          : int.tryParse(addressMap['number']?.toString() ?? '0') ?? 0,
      zipcode: addressMap['zipcode']?.toString() ?? '',
      lat: geoMap['lat']?.toString() ?? '',
      long: geoMap['long']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'username': username,
      'name': {
        'firstname': firstName,
        'lastname': lastName,
      },
      'phone': phone,
      'address': {
        'city': city,
        'street': street,
        'number': number,
        'zipcode': zipcode,
        'geolocation': {
          'lat': lat,
          'long': long,
        },
      },
    };
  }
}
