// lib/presentation/screens/admin/pedidos_admin_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/domain/model/pedido.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../providers/pedidos_admin_provider.dart';
import '../../widgets/status_dropdown.dart';

const _statusFilters = [
  ('',          'Todos'),
  ('pending',   'Pendientes'),
  ('confirmed', 'Confirmados'),
  ('shipped',   'Enviados'),
  ('delivered', 'Entregados'),
  ('cancelled', 'Cancelados'),
];

class PedidosAdminScreen extends ConsumerStatefulWidget {
  const PedidosAdminScreen({super.key});

  @override
  ConsumerState<PedidosAdminScreen> createState() => _PedidosAdminScreenState();
}

class _PedidosAdminScreenState extends ConsumerState<PedidosAdminScreen> {
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(() {
      if (_scrollCtrl.position.pixels >=
          _scrollCtrl.position.maxScrollExtent - 150) {
        ref.read(pedidosAdminProvider.notifier).loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(pedidosAdminProvider);
    final tt    = Theme.of(context).textTheme;

    return Column(
      children: [
        // â”€â”€ Header â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
        Container(
          color:   AppColors.surface,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child:   Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Pedidos', style: tt.headlineMedium),
                      Text('${state.total} pedidos',
                          style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    ],
                  ),
                  IconButton(
                    onPressed: ref.read(pedidosAdminProvider.notifier).refresh,
                    icon:      const Icon(Icons.refresh_rounded, color: AppColors.textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 34,
                child:  ListView(
                  scrollDirection: Axis.horizontal,
                  children: _statusFilters.map((f) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child:   ChoiceChip(
                      label:     Text(f.$2),
                      selected:  state.statusFilter == f.$1,
                      onSelected:(_) =>
                          ref.read(pedidosAdminProvider.notifier).setStatusFilter(f.$1),
                    ),
                  )).toList(),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),

        // â”€â”€ Contenido â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
        Expanded(
          child: Builder(builder: (_) {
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
                    Text(state.error!, style: const TextStyle(color: AppColors.error)),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: ref.read(pedidosAdminProvider.notifier).refresh,
                      child:     const Text('Reintentar'),
                    ),
                  ],
                ),
              );
            }
            if (state.orders.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('ðŸ›ï¸', style: TextStyle(fontSize: 52)),
                    SizedBox(height: 12),
                    Text('Sin pedidos',
                        style: TextStyle(
                          color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
              );
            }

            return ListView.separated(
              controller:      _scrollCtrl,
              padding:         const EdgeInsets.all(16),
              itemCount:       state.orders.length + (state.isLoadingMore ? 1 : 0),
              separatorBuilder:(_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                if (i >= state.orders.length) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child:   CircularProgressIndicator(
                        color: AppColors.accent, strokeWidth: 2,
                      ),
                    ),
                  );
                }
                final pedido = state.orders[i];
                return _OrderAdminCard(
                  pedido:    pedido,
                  onStatus: (s) => ref.read(pedidosAdminProvider.notifier)
                      .changeStatus(pedido.id, s),
                  onDetail: () => context.push('/admin/orders/${pedido.id}'),
                );
              },
            );
          }),
        ),
      ],
    );
  }
}

// â”€â”€ OrderAdminCard â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _OrderAdminCard extends StatelessWidget {
  final Pedido pedido;
  final void Function(PedidoStatus) onStatus;
  final VoidCallback               onDetail;

  const _OrderAdminCard({
    required this.pedido,
    required this.onStatus,
    required this.onDetail,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = formatDate(pedido.createdAt);

    return GestureDetector(
      onTap: onDetail,
      child: Container(
        padding:    const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color:        AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border:       Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Primera fila
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pedido #${pedido.id}',
                      style: const TextStyle(
                        color: AppColors.textPrimary, fontWeight: FontWeight.bold, fontSize: 15,
                      ),
                    ),
                    Text(
                      '${pedido.username} Â· $dateStr',
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
                StatusDropdown(current: pedido.status, onChange: onStatus),
              ],
            ),
            const SizedBox(height: 10),

            // Preview Ã­tems
            Wrap(
              spacing: 6, runSpacing: 4,
              children: [
                ...pedido.items.take(2).map((item) => Container(
                  padding:    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color:        AppColors.surface2,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${item.quantity}× ${item.productoNombre}',
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 11),
                    maxLines: 1, overflow: TextOverflow.ellipsis,
                  ),
                )),
                if (pedido.items.length > 2)
                  Text('+${pedido.items.length - 2} más',
                      style: const TextStyle(color: AppColors.textFaint, fontSize: 11)),
              ],
            ),
            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 8),

            // Footer
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${pedido.numItems} producto${pedido.numItems != 1 ? "s" : ""}',
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
                Row(
                  children: [
                    Text(
                      formatPrice(pedido.total),
                      style: const TextStyle(
                        color: AppColors.accent, fontWeight: FontWeight.bold, fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.chevron_right, color: AppColors.textFaint, size: 18),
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





