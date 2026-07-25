import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_inventario_app/data/remote/api/ecommerce_remote_datasource.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PaymentStatusScreen extends ConsumerStatefulWidget {
  final String clientTransactionId;
  const PaymentStatusScreen({Key? key, required this.clientTransactionId}) : super(key: key);

  @override
  ConsumerState<PaymentStatusScreen> createState() => _PaymentStatusScreenState();
}

class _PaymentStatusScreenState extends ConsumerState<PaymentStatusScreen> {
  Timer? _timer;
  String _status = 'PENDIENTE';

  @override
  void initState() {
    super.initState();
    // Iniciar polling
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      _checkStatus();
    });
  }

  Future<void> _checkStatus() async {
    try {
      final api = ref.read(ecommerceDatasourceProvider);
      final pedidos = await api.getMisPedidos();
      
      final pedido = pedidos.firstWhere(
        (p) => p.clientTransactionId == widget.clientTransactionId,
      );

      if (pedido.estado == 'PAGADO') {
        _timer?.cancel();
        setState(() => _status = 'PAGADO');
      } else if (pedido.estado == 'CANCELADO') {
        _timer?.cancel();
        setState(() => _status = 'CANCELADO');
      }
    } catch (e) {
      // Ignore errors during polling
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estado del Pago'), automaticallyImplyLeading: false),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_status == 'PENDIENTE') ...[
              const CircularProgressIndicator(),
              const SizedBox(height: 24),
              const Text(
                'Abre la aplicación de PayPhone en tu celular y aprueba el pago.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 12),
              const Text('Esperando confirmación...'),
            ] else if (_status == 'PAGADO') ...[
              const Icon(Icons.check_circle, color: Colors.green, size: 100),
              const SizedBox(height: 24),
              const Text('¡Pago Confirmado!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text('Tu compra ha sido procesada exitosamente.'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/ecommerce/pedidos'),
                child: const Text('Ver Mis Pedidos'),
              ),
            ] else ...[
              const Icon(Icons.cancel, color: Colors.red, size: 100),
              const SizedBox(height: 24),
              const Text('Pago Cancelado', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/ecommerce/cart'),
                child: const Text('Volver al Carrito'),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
