import 'package:dio/dio.dart';

class ApiServerElcood {
  final Dio _dio;
  static const String _baseUrl = 'https://fakestoreapi.com/';

  ApiServerElcood({required Dio dio}) : _dio = dio {
    _dio.options.baseUrl = _baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 15);
    _dio.options.receiveTimeout = const Duration(seconds: 15);
  }

  /// إنشاء Headers موحدة وإضافة الـ Token تلقائياً في حال وجوده
  Options _buildOptions({String? token}) {
    final Map<String, dynamic> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    return Options(headers: headers);
  }

  /// طلب GET: لجلب البيانات (منتجات، تصنيفات، مستخدمين، سلة)
  Future<dynamic> get({
    required String endpoint,
    String? token,
    Map<String, dynamic>? queryParameters,
  }) async {
    Response response = await _dio.get(
      endpoint,
      queryParameters: queryParameters,
      options: _buildOptions(token: token),
    );

    return response.data;
  }

  /// طلب POST: لإرسال البيانات (تسجيل الدخول، إنشاء حساب، إضافة منتج، حفظ سلة)
  Future<dynamic> post({
    required String endpoint,
    required dynamic body,
    String? token,
  }) async {
    Response response = await _dio.post(
      endpoint,
      data: body,
      options: _buildOptions(token: token),
    );

    return response.data;
  }

  /// طلب PUT: لتعديل البيانات
  Future<dynamic> put({
    required String endpoint,
    required dynamic body,
    String? token,
  }) async {
    Response response = await _dio.put(
      endpoint,
      data: body,
      options: _buildOptions(token: token),
    );

    return response.data;
  }

  /// طلب DELETE: لحذف عنصر (منتج، عنصر سلة، مستخدم)
  Future<dynamic> delete({
    required String endpoint,
    dynamic body,
    String? token,
  }) async {
    Response response = await _dio.delete(
      endpoint,
      data: body,
      options: _buildOptions(token: token),
    );

    if (response.data != null) {
      return response.data;
    }

    return {'status': true, 'message': 'Deleted successfully'};
  }
}
