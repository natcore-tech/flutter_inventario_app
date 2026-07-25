// lib/presentation/screens/catalog/home_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/app_colors.dart';
import '../../providers/public_catalog_provider.dart';
import '../../widgets/producto_image.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogState = ref.watch(publicCatalogProvider);
    final tt = Theme.of(context).textTheme;

    // Extraer categorías únicas de los productos (solo para demo visual)
    final categoriasMap = <int, String>{};
    for (var p in catalogState.productos) {
      if (p.categoria != null && !categoriasMap.containsKey(p.categoriaId)) {
        categoriasMap[p.categoriaId] = p.categoria!.nombre;
      }
    }
    final categorias = categoriasMap.values.toList();
    if (categorias.isEmpty) categorias.addAll(['Novedades', 'Ofertas', 'Tecnología', 'Ropa']);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── App Bar ──────────────────────────────────────────────
          SliverAppBar(
            backgroundColor: AppColors.surface.withOpacity(0.9),
            floating: true,
            pinned: true,
            elevation: 0,
            title: Row(
              children: [
                const Icon(Icons.flash_on, color: AppColors.accent),
                const SizedBox(width: 8),
                Text(
                  'Stock Master',
                  style: tt.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.search, color: AppColors.textPrimary),
                onPressed: () {
                  context.go('/catalog');
                },
              ),
              const SizedBox(width: 8),
            ],
          ),

          SliverToBoxAdapter(child: const SizedBox(height: 16)),

          // ── Hero Banner ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6B48FF), Color(0xFFC048FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6B48FF).withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      top: -30,
                      child: Icon(Icons.shopping_bag, size: 200, color: Colors.white.withOpacity(0.1)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'COLECCIÓN OTOÑO',
                              style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Hasta 50%\nde descuento',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Categorías Rápidas ──────────────────────────────────
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Categorías', style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                      Text('Ver todo', style: tt.bodySmall?.copyWith(color: AppColors.accent, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: categorias.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: ActionChip(
                          backgroundColor: AppColors.surface,
                          side: const BorderSide(color: AppColors.borderLight, width: 1),
                          label: Text(categorias[index]),
                          labelStyle: const TextStyle(color: AppColors.textPrimary),
                          onPressed: () {
                            context.go('/catalog');
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // ── Productos Destacados ────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Destacados', style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  GestureDetector(
                    onTap: () => context.go('/catalog'),
                    child: Text('Ver todo', style: tt.bodySmall?.copyWith(color: AppColors.accent, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),

          if (catalogState.isLoading && catalogState.productos.isEmpty)
            const SliverToBoxAdapter(
              child: Center(child: Padding(padding: EdgeInsets.all(32.0), child: CircularProgressIndicator(color: AppColors.accent))),
            )
          else if (catalogState.productos.isEmpty)
            const SliverToBoxAdapter(
              child: Center(child: Padding(padding: EdgeInsets.all(32.0), child: Text('No hay productos', style: TextStyle(color: AppColors.textSecondary)))),
            )
          else
            SliverToBoxAdapter(
              child: SizedBox(
                height: 280,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: catalogState.productos.length > 5 ? 5 : catalogState.productos.length,
                  itemBuilder: (context, index) {
                    final p = catalogState.productos[index];
                    return Container(
                      width: 160,
                      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.borderLight),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => context.go('/catalog/${p.id}'),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  ProductoImageWidget(imageUrl: p.imageUrl, borderRadius: BorderRadius.zero),
                                  if (p.categoria != null)
                                    Positioned(
                                      top: 8,
                                      left: 8,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.black.withOpacity(0.6),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          p.categoria!.nombre,
                                          style: const TextStyle(color: Colors.white, fontSize: 10),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      p.nombre,
                                      style: tt.bodyMedium?.copyWith(
                                        color: AppColors.textPrimary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      '\$${p.precio.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        color: AppColors.accent,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

          // Espacio final para evitar la nav bar
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}