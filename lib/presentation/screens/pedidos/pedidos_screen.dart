// lib/presentation/screens/pedidos/pedidos_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import 'package:flutter_inventario_app/domain/model/pedido.dart';
import 'package:flutter_inventario_app/domain/model/ecommerce_order.dart';
import '../../providers/ecommerce_pedidos_provider.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/producto_image.dart';

class PedidosScreen extends ConsumerStatefulWidget {
  const PedidosScreen({super.key});

  @override
  ConsumerState<PedidosScreen> createState() => _PedidosScreenState();
}

class _PedidosScreenState extends ConsumerState<PedidosScreen> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ecommercePedidosProvider);
    final tt    = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Mis Pedidos', style: tt.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: ref.read(ecommercePedidosProvider.notifier).refresh,
            icon: const Icon(Icons.refresh_rounded, color: AppColors.textPrimary),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Builder(builder: (_) {
        if (state.isLoading && state.orders.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.accent),
          );
        }
        if (state.error != null && state.orders.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: AppColors.error),
                const SizedBox(height: 16),
                Text(state.error!, style: const TextStyle(color: AppColors.error)),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: ref.read(ecommercePedidosProvider.notifier).refresh,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }
        if (state.orders.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: AppColors.surface2,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.local_shipping_outlined, size: 80, color: AppColors.textFaint.withOpacity(0.5)),
                ),
                const SizedBox(height: 24),
                Text(
                  'Aún no tienes pedidos',
                  style: tt.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tus compras recientes aparecerán aquí.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: () => context.go('/catalog'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.surface,
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.borderLight),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Explorar Catálogo'),
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          itemCount: state.orders.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (_, i) {
            final pedido = state.orders[i];
            return _OrderCard(
              pedido: pedido,
              onTap: () => context.push('/orders/${pedido.id}'),
            );
          },
        );
      }),
    );
  }
}

PedidoStatus _mapStatus(String estado) {
  switch (estado) {
    case 'PEN': return PedidoStatus.pending;
    case 'PAG': return PedidoStatus.confirmed;
    case 'ENV': return PedidoStatus.shipped;
    case 'ENT': return PedidoStatus.delivered;
    case 'CAN': return PedidoStatus.cancelled;
    default:    return PedidoStatus.pending;
  }
}

// ── OrderCard ───────────────────────────────────────────────────
class _OrderCard extends StatelessWidget {
  final EcommerceOrder pedido;
  final VoidCallback onTap;
  const _OrderCard({required this.pedido, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final tt      = Theme.of(context).textTheme;
    final dateStr = formatDate(pedido.fechaCreacion);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.borderLight, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Orden #${pedido.id}', style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    const SizedBox(height: 2),
                    Text(dateStr, style: tt.bodySmall?.copyWith(color: AppColors.textSecondary)),
                  ],
                ),
                StatusBadge(status: _mapStatus(pedido.estado)),
              ],
            ),
            const SizedBox(height: 16),

            // Avatares de productos visuales
            if (pedido.detalles.isNotEmpty)
              Row(
                children: [
                  ...pedido.detalles.take(4).map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.surface2,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.borderLight),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: item.producto.imageUrl != null && item.producto.imageUrl!.isNotEmpty
                            ? ProductoImageWidget(imageUrl: item.producto.imageUrl, borderRadius: BorderRadius.zero)
                            : const Icon(Icons.inventory_2_outlined, color: AppColors.textFaint, size: 20),
                      ),
                    );
                  }),
                  if (pedido.detalles.length > 4)
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.surface2,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '+${pedido.detalles.length - 4}',
                        style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold),
                      ),
                    ),
                ],
              ),
            
            const SizedBox(height: 16),
            Divider(height: 1, color: AppColors.borderLight.withOpacity(0.5)),
            const SizedBox(height: 16),

            // Footer
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${pedido.detalles.length} ítem${pedido.detalles.length != 1 ? "s" : ""}',
                  style: tt.bodyMedium?.copyWith(color: AppColors.textSecondary),
                ),
                Row(
                  children: [
                    Text(
                      'Total: ',
                      style: tt.bodyMedium?.copyWith(color: AppColors.textSecondary),
                    ),
                    Text(
                      formatPrice(pedido.total),
                      style: const TextStyle(
                        color: AppColors.accent, fontSize: 18, fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_ios_rounded, color: AppColors.textFaint, size: 14),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
