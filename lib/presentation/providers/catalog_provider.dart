// lib/presentation/providers/catalog_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/domain/repository/categoria_repository.dart';
import 'package:flutter_inventario_app/data/repository/categoria_repository_impl.dart';
import 'package:flutter_inventario_app/domain/repository/producto_repository.dart';
import 'package:flutter_inventario_app/data/repository/producto_repository_impl.dart';
import 'package:flutter_inventario_app/domain/model/categoria.dart';
import 'package:flutter_inventario_app/domain/model/producto.dart';
import '../../data/remote/api/dio_client.dart';

class CatalogState {
  final List<Producto> products;
  final List<Categoria> categories;
  final bool isLoading;
  final String? error;
  final String? search;
  final int? categoryId;

  const CatalogState({
    this.products = const [],
    this.categories = const [],
    this.isLoading = false,
    this.error,
    this.search,
    this.categoryId,
  });

  CatalogState copyWith({
    List<Producto>? products,
    List<Categoria>? categories,
    bool? isLoading,
    String? error,
    String? search,
    int? categoryId,
  }) => CatalogState(
    products: products ?? this.products,
    categories: categories ?? this.categories,
    isLoading: isLoading ?? this.isLoading,
    error: error,
    search: search ?? this.search,
    categoryId: categoryId ?? this.categoryId,
  );
}

class CatalogNotifier extends StateNotifier<CatalogState> {
  final ProductoRepository _productDs;
  final CategoriaRepository _categoryDs;

  CatalogNotifier(this._productDs, this._categoryDs) : super(const CatalogState()) {
    loadCategories();
    load();
  }

  Future<void> loadCategories() async {
    try {
      final cats = await _categoryDs.getCategorias();
      state = state.copyWith(categories: cats);
    } catch (e) {
      // Ignore category load error for now
    }
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final prods = await _productDs.getProductos();
      // Apply filters locally since our DataSource doesn't support query parameters yet
      final filtered = prods.where((p) {
        bool matches = true;
        if (state.categoryId != null && p.categoriaId != state.categoryId) {
          matches = false;
        }
        if (state.search != null && state.search!.isNotEmpty) {
          if (!p.nombre.toLowerCase().contains(state.search!.toLowerCase())) {
            matches = false;
          }
        }
        return matches;
      }).toList();

      state = state.copyWith(
        products: filtered,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void search(String query) {
    state = state.copyWith(search: query);
    load();
  }

  void setCategory(int? id) {
    state = state.copyWith(categoryId: id);
    load();
  }

  void clearFilters() {
    state = state.copyWith(
      search: null,
      categoryId: null,
    );
    load();
  }
}

final catalogProvider = StateNotifierProvider<CatalogNotifier, CatalogState>((ref) {
  return CatalogNotifier(
    ref.watch(productoRepositoryProvider),
    ref.watch(categoriaRepositoryProvider),
  );
});

final categoriesProvider = Provider<AsyncValue<List<Categoria>>>((ref) {
  final state = ref.watch(catalogProvider);
  return AsyncValue.data(state.categories);
});
