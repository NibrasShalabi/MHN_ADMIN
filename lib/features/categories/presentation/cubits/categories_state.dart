import 'package:equatable/equatable.dart';

import '../../domain/entities/category.dart';

enum CategoriesStatus { initial, loading, loaded, error }

class CategoriesState extends Equatable {
  final CategoriesStatus status;
  final List<Category> categories;
  final String? errorMessage;

  /// One-shot message after a refused change (a category still in use).
  final String? notice;

  const CategoriesState({
    this.status = CategoriesStatus.initial,
    this.categories = const [],
    this.errorMessage,
    this.notice,
  });

  CategoriesState copyWith({
    CategoriesStatus? status,
    List<Category>? categories,
    String? errorMessage,
    String? notice,
  }) {
    return CategoriesState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      errorMessage: errorMessage,
      notice: notice,
    );
  }

  @override
  List<Object?> get props => [status, categories, errorMessage, notice];
}