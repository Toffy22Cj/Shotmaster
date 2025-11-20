// lib/core/network/api_response.dart
class ApiResponse<T> {
  final T? data;
  final String? message;
  final int statusCode;
  final bool success;

  ApiResponse({
    this.data,
    this.message,
    required this.statusCode,
    required this.success,
  });

  factory ApiResponse.success(T data, {String? message, int statusCode = 200}) {
    return ApiResponse(
      data: data,
      message: message,
      statusCode: statusCode,
      success: true,
    );
  }

  factory ApiResponse.error({String? message, int statusCode = 400}) {
    return ApiResponse(
      data: null,
      message: message,
      statusCode: statusCode,
      success: false,
    );
  }
}