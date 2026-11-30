import 'package:jwt_decoder/jwt_decoder.dart';

/// كائن يحمل بيانات المستخدم المستخرجة من الـ JWT Token بأسماء واضحة ومفهومة
class UserTokenData {
  final String userId;
  final String username;
  final String email;
  final DateTime? expirationDate;

  UserTokenData({
    required this.userId,
    required this.username,
    required this.email,
    this.expirationDate,
  });

  /// تحويل الـ Map القادمة من فك تشفير الـ JWT إلى كائن مفهوم
  factory UserTokenData.fromJwtMap(Map<String, dynamic> jwtMap) {
    DateTime? expDate;
    if (jwtMap['exp'] != null) {
      expDate = DateTime.fromMillisecondsSinceEpoch(
        (jwtMap['exp'] as int) * 1000,
        isUtc: true,
      ).toLocal();
    }

    return UserTokenData(
      userId: (jwtMap['sub'] ?? jwtMap['id'] ?? '').toString(),
      username: (jwtMap['user'] ?? jwtMap['username'] ?? '').toString(),
      email: (jwtMap['email'] ?? '').toString(),
      expirationDate: expDate,
    );
  }

  @override
  String toString() {
    return 'UserTokenData(userId: $userId, username: $username, email: $email, expirationDate: $expirationDate)';
  }
}

/// خدمة فك تشفير والتعامل مع الـ Token
class TokenDecoderService {
  /// فك تشفير الـ JWT Token واستخراج البيانات في كائن UserTokenData
  static UserTokenData? decodeToken(String token) {
    try {
      if (token.isEmpty || JwtDecoder.isExpired(token)) {
        return null;
      }

      final Map<String, dynamic> decodedJwt = JwtDecoder.decode(token);
      return UserTokenData.fromJwtMap(decodedJwt);
    } catch (_) {
      return null;
    }
  }

  /// التحقق من صلاحية الـ Token (هل انتهت مدته؟)
  static bool isTokenExpired(String token) {
    try {
      return JwtDecoder.isExpired(token);
    } catch (_) {
      return true;
    }
  }

  /// متبقي وقت صلاحية الـ Token
  static Duration getTokenRemainingTime(String token) {
    try {
      return JwtDecoder.getRemainingTime(token);
    } catch (_) {
      return Duration.zero;
    }
  }
}
