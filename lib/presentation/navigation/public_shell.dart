// lib/presentation/navigation/public_shell.dart

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/ecommerce_cart_provider.dart';
import '../../theme/app_colors.dart';

class PublicShell extends ConsumerWidget {
  final Widget child;
  final bool   showCart;
  const PublicShell({super.key, required this.child, this.showCart = true});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(ecommerceCartProvider);
    final cartCount = cartState.valueOrNull?.items.fold<int>(0, (sum, item) => sum + item.cantidad) ?? 0;
    final location  = GoRouterState.of(context).matchedLocation;

    int _selectedIndex() {
      if (location.startsWith('/catalog')) return 1;
      if (location.startsWith('/orders'))  return 2;
      if (location.startsWith('/cart'))    return 3;
      if (location.startsWith('/profile')) return 4;
      return 0;
    }

    return Scaffold(
      extendBody: true, // Importante para que el body pase por debajo del glass
      body: child,
      bottomNavigationBar: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface.withOpacity(0.7),
              border: const Border(top: BorderSide(color: AppColors.borderLight, width: 0.5)),
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.transparent, // El color lo da el contenedor de atrás
              elevation: 0,
              currentIndex: _selectedIndex(),
              type:         BottomNavigationBarType.fixed,
              items: [
                const BottomNavigationBarItem(
                  icon:  Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home),
                  label: 'Inicio',
                ),
                const BottomNavigationBarItem(
                  icon:  Icon(Icons.grid_view_outlined),
                  activeIcon: Icon(Icons.grid_view),
                  label: 'Catálogo',
                ),
                const BottomNavigationBarItem(
                  icon:  Icon(Icons.receipt_long_outlined),
                  activeIcon: Icon(Icons.receipt_long),
                  label: 'Pedidos',
                ),
                BottomNavigationBarItem(
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Icon(Icons.shopping_cart_outlined),
                      if (cartCount > 0)
                        Positioned(
                          right: -6,
                          top:   -4,
                          child: Container(
                            padding:    const EdgeInsets.all(3),
                            decoration: const BoxDecoration(
                              color: AppColors.error,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              cartCount > 99 ? '99+' : cartCount.toString(),
                              style: const TextStyle(
                                color:    Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  activeIcon: const Icon(Icons.shopping_cart),
                  label: 'Carrito',
                ),
                const BottomNavigationBarItem(
                  icon:  Icon(Icons.person_outline),
                  activeIcon: Icon(Icons.person),
                  label: 'Perfil',
                ),
              ],
              onTap: (index) {
                switch (index) {
                  case 0: context.go('/');        break;
                  case 1: context.go('/catalog'); break;
                  case 2: context.go('/orders');   break;
                  case 3: context.go('/cart');    break;
                  case 4: context.go('/profile'); break;
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}