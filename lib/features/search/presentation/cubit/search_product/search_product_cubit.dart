import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:al_attrash/features/search/domain/repository/search_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'search_product_state.dart';

class SearchProductCubit extends Cubit<SearchProductState> {
  final SearchRepo searchRepo;
  List<ProductModel> _allProducts = [];
  String _currentQuery = '';

  SearchProductCubit(this.searchRepo) : super(SearchProductInitial());

  List<ProductModel> get allProducts => _allProducts;
  String get currentQuery => _currentQuery;

  /// تحميل جميع المنتجات في الذاكرة لتفعيل البحث اللحظي الفوري
  Future<void> loadAllProductsForSearch() async {
    // إذا كانت المنتجات موجودة بالفعل، لا داعي لإعادة إظهار الـ Loading
    if (_allProducts.isEmpty) {
      emit(SearchProductLoading());
    }

    Either<Failure, List<ProductModel>> result = await searchRepo
        .searchProducts();

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) emit(SearchProductFailure(failure.errorMassage));
      },
      (products) {
        _allProducts = products;
        if (!isClosed) {
          // إذا كان المستخدم قد كتب أحرفاً أثناء التحميل، نفلتر فوراً بناءً على ما كتبه
          if (_currentQuery.trim().isNotEmpty) {
            searchProducts(_currentQuery);
          } else {
            emit(SearchProductSuccess(_allProducts));
          }
        }
      },
    );
  }

  /// البحث الفوري في المنتجات من اسمها فقط بناءً على الأحرف المكتوبة
  void searchProducts(String query) {
    _currentQuery = query;

    // إذا لم تكن المنتجات قد حُمّلت بعد من الـ API، نبدأ تحميلها
    if (_allProducts.isEmpty && state is! SearchProductLoading) {
      loadAllProductsForSearch();
      return;
    }

    final queryClean = _normalize(query);

    // إذا كان حقل البحث فارغاً، نعيد جميع المنتجات
    if (queryClean.isEmpty) {
      emit(SearchProductSuccess(_allProducts));
      return;
    }

    // 🔍 فلترة فورية حسب اسم المنتج (Product Name / Title) فقط بمجرد كتابة أي حرف
    final filteredProducts = _allProducts.where((product) {
      final productNameNormalized = _normalize(product.name);
      return productNameNormalized.contains(queryClean);
    }).toList();

    emit(SearchProductSuccess(filteredProducts));
  }

  /// توحيد الأحرف للبحث الدقيق (حروف صغيرة، وإزالة الفروق الإملائية)
  String _normalize(String input) {
    return input
        .toLowerCase()
        .replaceAll(RegExp(r'[أإآ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .trim();
  }
}

// Alias for compatibility
typedef SearchproductCubit = SearchProductCubit;
