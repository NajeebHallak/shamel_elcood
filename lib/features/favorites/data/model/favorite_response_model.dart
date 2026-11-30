class FavoriteResponseModel {
  final String message;
  final bool isSuccess;

  FavoriteResponseModel({
    required this.message,
    this.isSuccess = true,
  });

  factory FavoriteResponseModel.fromJson(Map<String, dynamic> json) {
    return FavoriteResponseModel(
      message: json['message'] as String? ?? 'تمت العملية بنجاح',
      isSuccess: (json['status'] as bool?) ?? true,
    );
  }
}
