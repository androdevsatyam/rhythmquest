import 'package:equatable/equatable.dart';

/// Generic API response wrapper.
class ApiResponse<T> extends Equatable {
  const ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.statusCode,
  });

  final bool success;
  final T? data;
  final String? message;
  final int? statusCode;

  @override
  List<Object?> get props => [success, data, message, statusCode];
}
