// lib/presentation/screens/auth/login_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/app_colors.dart';
import '../../../core/utils/validators.dart';
import 'package:flutter_inventario_app/domain/model/auth_state.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/auth_button.dart';
import '../../widgets/auth_text_field.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _submitted = true);
    if (!_formKey.currentState!.validate()) return;
    await ref.read(authProvider.notifier).login(
          _userCtrl.text,
          _passCtrl.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final isLoading = authState.isChecking;
    final error = authState.error;
    final tt = Theme.of(context).textTheme;

    // Escuchar cambios de estado para navegar
    ref.listen<AuthState>(authProvider, (_, next) {
      if (next.isAuthenticated) {
        final dest = next.isStaff ? '/admin' : '/';
        context.go(dest);
      }
    });

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80),

              // Logo
              Center(
                child: Text('Stock Master',textAlign: TextAlign.center, 
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.0,
                    shadows: [
                      Shadow(
                        color: AppColors.accent.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text('Inicia sesiÃ³n en tu cuenta', style: tt.bodyMedium),
              const SizedBox(height: 48),

              // Card del formulario
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Error general del servidor
                      if (error != null) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.error.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: AppColors.error.withValues(alpha: 0.3)),
                          ),
                          child: Text(
                            error,
                            style: const TextStyle(
                                color: AppColors.error, fontSize: 13),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // Campo usuario
                      AuthTextField(
                        label: 'Usuario',
                        hint: 'tu_usuario',
                        controller: _userCtrl,
                        enabled: !isLoading,
                        validator: _submitted ? validateUsername : null,
                        onChanged: (_) =>
                            ref.read(authProvider.notifier).clearError(),
                      ),
                      const SizedBox(height: 16),

                      // Campo contraseÃ±a
                      AuthTextField(
                        label: 'ContraseÃ±a',
                        hint: 'â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢',
                        controller: _passCtrl,
                        isPassword: true,
                        enabled: !isLoading,
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.done,
                        validator: _submitted
                            ? (v) => (v == null || v.isEmpty)
                                ? 'Campo obligatorio'
                                : null
                            : null,
                        onChanged: (_) =>
                            ref.read(authProvider.notifier).clearError(),
                      ),
                      const SizedBox(height: 24),

                      // BotÃ³n
                      AuthButton(
                        label: 'Iniciar sesiÃ³n',
                        onPressed: _submit,
                        isLoading: isLoading,
                      ),

                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => context.push('/forgot-password'),
                        child: const Text('Â¿Olvidaste tu contraseÃ±a?'),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Link al registro
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Â¿No tienes cuenta? ', style: tt.bodyMedium),
                  TextButton(
                    onPressed: () => context.push('/register'),
                    child: const Text('RegÃ­strate'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

