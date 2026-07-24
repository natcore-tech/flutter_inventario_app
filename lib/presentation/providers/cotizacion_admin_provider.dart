import 'package:flutter_inventario_app/domain/model/proveedor.dart';
// lib/presentation/providers/admin/cotizacion_admin_provider.dart
import 'package:flutter_inventario_app/domain/model/cotizacion.dart';
import 'package:flutter_inventario_app/domain/model/proveedor_lite.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/domain/repository/cotizacion_repository.dart';
import 'package:flutter_inventario_app/data/repository/cotizacion_repository_impl.dart';
import 'package:flutter_inventario_app/domain/repository/proveedor_lite_repository.dart';
import 'package:flutter_inventario_app/data/repository/proveedor_lite_repository_impl.dart';
import 'package:flutter_inventario_app/data/repository/proveedor_repository_impl.dart';
export 'producto_search_provider.dart' show productosSearchProvider;

// â”€â”€ Datos de apoyo para el selector de proveedor â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
final proveedoresListProvider = FutureProvider<List<Proveedor>>((ref) {
  return ref.watch(proveedorRepositoryProvider).getProveedores();
});

class CotizacionAdminState {
  final List<Cotizacion> cotizaciones;
  final bool             isLoading;
  final String?          error;
  final String           search;
  final CotizacionFormState formState;

  const CotizacionAdminState({
    this.cotizaciones = const [],
    this.isLoading    = false,
    this.error,
    this.search        = '',
    this.formState     = const CotizacionFormIdle(),
  });

  List<Cotizacion> get filtered => search.isEmpty
      ? cotizaciones
      : cotizaciones.where((c) =>
          c.codigoCotizacion.toLowerCase().contains(search.toLowerCase())).toList();

  CotizacionAdminState copyWith({
    List<Cotizacion>? cotizaciones,
    bool?    isLoading,
    String?  error,
    String?  search,
    CotizacionFormState? formState,
  }) => CotizacionAdminState(
    cotizaciones: cotizaciones ?? this.cotizaciones,
    isLoading:    isLoading    ?? this.isLoading,
    error:        error,
    search:       search       ?? this.search,
    formState:    formState    ?? this.formState,
  );
}

sealed class CotizacionFormState { const CotizacionFormState(); }
class CotizacionFormIdle    extends CotizacionFormState { const CotizacionFormIdle(); }
class CotizacionFormSaving  extends CotizacionFormState { const CotizacionFormSaving(); }
class CotizacionFormSuccess extends CotizacionFormState {
  final String message;
  const CotizacionFormSuccess(this.message);
}
class CotizacionFormError extends CotizacionFormState {
  final String message;
  const CotizacionFormError(this.message);
}

class CotizacionAdminNotifier extends StateNotifier<CotizacionAdminState> {
  final CotizacionRepository _datasource;

  CotizacionAdminNotifier(this._datasource) : super(const CotizacionAdminState()) {
    load();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = await _datasource.getCotizaciones();
      state = state.copyWith(cotizaciones: result, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString().replaceAll('Exception: ', ''),
      );
    }
  }

  void setSearch(String q) => state = state.copyWith(search: q);

  Future<void> crearCotizacion({
    required int proveedorId,
    required String codigoCotizacion,
    required DateTime fechaValidez,
    required double totalPropuesto,
    required List<CotizacionDetalle> detalles,
  }) async {
    state = state.copyWith(formState: const CotizacionFormSaving());
    try {
      final creada = await _datasource.crearCotizacion(
        proveedorId:      proveedorId,
        codigoCotizacion: codigoCotizacion,
        fechaValidez:     fechaValidez,
        totalPropuesto:   totalPropuesto,
        detalles:         detalles,
      );
      state = state.copyWith(
        cotizaciones: [creada, ...state.cotizaciones],
        formState: const CotizacionFormSuccess('CotizaciÃ³n creada correctamente'),
      );
    } catch (e) {
      state = state.copyWith(
        formState: CotizacionFormError(e.toString().replaceAll('Exception: ', '')),
      );
    }
  }

  Future<void> deleteCotizacion(int id) async {
    try {
      await _datasource.deleteCotizacion(id);
      state = state.copyWith(
        cotizaciones: state.cotizaciones.where((c) => c.id != id).toList(),
      );
    } catch (e) {
      state = state.copyWith(error: e.toString().replaceAll('Exception: ', ''));
    }
  }

  void resetFormState() => state = state.copyWith(formState: const CotizacionFormIdle());
}

final cotizacionAdminProvider =
    StateNotifierProvider<CotizacionAdminNotifier, CotizacionAdminState>((ref) {
  return CotizacionAdminNotifier(ref.watch(cotizacionRepositoryProvider));
});
