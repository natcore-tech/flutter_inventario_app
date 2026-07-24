// lib/presentation/screens/admin/numeros_serie_admin_screen.dart

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/remote/api/image_upload_service.dart';
import '../../../theme/app_colors.dart';
import 'package:flutter_inventario_app/domain/model/numero_serie.dart';
import '../../providers/numero_serie_provider.dart';

class NumerosSerieAdminScreen extends ConsumerStatefulWidget {
  const NumerosSerieAdminScreen({super.key});

  @override
  ConsumerState<NumerosSerieAdminScreen> createState() => _NumerosSerieAdminScreenState();
}

class _NumerosSerieAdminScreenState extends ConsumerState<NumerosSerieAdminScreen> {
  String _searchQuery = '';
  String _filtroEstado = 'Todos';

  final List<String> _opcionesFiltro = ['Todos', 'DISPONIBLE', 'VENDIDO', 'DAÑADO', 'PERDIDO'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(numerosSerieProvider.notifier).cargarNumerosSerie();
    });
  }

  void _mostrarDialogoCreacionManual(BuildContext context) {
    final productoIdController = TextEditingController();
    final serialController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final picker = ImagePicker();
    XFile? fotoSeleccionada;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setStateDialog) {
          Future<void> tomarFoto() async {
            final foto = await picker.pickImage(
              source: ImageSource.camera,
              imageQuality: 85,
              maxWidth: 1280,
            );
            if (foto != null) {
              setStateDialog(() => fotoSeleccionada = foto);
            }
          }

          return AlertDialog(
            backgroundColor: AppColors.surface,
            title: const Text('Ajuste Manual', style: TextStyle(color: AppColors.textPrimary)),
            content: SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Ingresa un serial directamente al inventario.',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: productoIdController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'ID del Producto'),
                      style: const TextStyle(color: AppColors.textPrimary),
                      validator: (v) => v == null || v.isEmpty ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: serialController,
                      decoration: const InputDecoration(labelText: 'Código Serial'),
                      style: const TextStyle(color: AppColors.textPrimary),
                      validator: (v) => v == null || v.trim().isEmpty ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (fotoSeleccionada != null) ...[
                          FutureBuilder<Uint8List>(
                            future: fotoSeleccionada!.readAsBytes(),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                return const SizedBox(width: 48, height: 48);
                              }
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.memory(snapshot.data!, width: 48, height: 48, fit: BoxFit.cover),
                              );
                            },
                          ),
                          const SizedBox(width: 12),
                        ],
                        IntrinsicWidth(
                          child: OutlinedButton.icon(
                            onPressed: tomarFoto,
                            icon: Icon(fotoSeleccionada == null ? Icons.camera_alt_outlined : Icons.refresh, size: 18),
                            label: Text(fotoSeleccionada == null ? 'Tomar foto' : 'Retomar'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancelar', style: TextStyle(color: AppColors.textSecondary)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.accent),
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;

                  final nuevoSerie = NumeroSerie(
                    productoId: int.parse(productoIdController.text.trim()),
                    codigoSerial: serialController.text.trim(),
                    estado: 'DISPONIBLE', // Por defecto entra disponible
                  );

                  await ref.read(numerosSerieProvider.notifier).agregarNumeroSerie(
                    nuevoSerie,
                    foto: fotoSeleccionada,
                  );
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Guardar'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _mostrarDialogoEdicion(BuildContext context, NumeroSerie serie) {
    final serialController = TextEditingController(text: serie.codigoSerial);
    String estadoSeleccionado = serie.estado;
    final estadosPosibles = ['DISPONIBLE', 'VENDIDO', 'DAÑADO', 'PERDIDO'];
    final picker = ImagePicker();
    final imageUploadService = ImageUploadService();
    XFile? nuevaFoto;
    bool subiendoFoto = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setStateDialog) {
          Future<void> tomarFoto() async {
            final foto = await picker.pickImage(
              source: ImageSource.camera,
              imageQuality: 85,
              maxWidth: 1280,
            );
            if (foto != null) {
              setStateDialog(() => nuevaFoto = foto);
            }
          }

          return AlertDialog(
            backgroundColor: AppColors.surface,
            title: const Text('Editar Serial', style: TextStyle(color: AppColors.textPrimary)),
            content: SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: serialController,
                    decoration: const InputDecoration(labelText: 'Código Serial'),
                    style: const TextStyle(color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: estadoSeleccionado,
                    dropdownColor: AppColors.surface2,
                    style: const TextStyle(color: AppColors.textPrimary),
                    decoration: const InputDecoration(labelText: 'Estado'),
                    items: estadosPosibles.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                    onChanged: (val) {
                      if (val != null) setStateDialog(() => estadoSeleccionado = val);
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (nuevaFoto != null) ...[
                        FutureBuilder<Uint8List>(
                          future: nuevaFoto!.readAsBytes(),
                          builder: (context, snapshot) {
                            if (!snapshot.hasData) {
                              return const SizedBox(width: 48, height: 48);
                            }
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.memory(snapshot.data!, width: 48, height: 48, fit: BoxFit.cover),
                            );
                          },
                        ),
                        const SizedBox(width: 12),
                      ] else if (serie.fotoUrl != null) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            serie.fotoUrl!,
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(Icons.qr_code, color: AppColors.accent),
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                      IntrinsicWidth(
                        child: OutlinedButton.icon(
                          onPressed: subiendoFoto ? null : tomarFoto,
                          icon: Icon(
                            (nuevaFoto == null && serie.fotoUrl == null) ? Icons.camera_alt_outlined : Icons.refresh,
                            size: 18,
                          ),
                          label: Text((nuevaFoto == null && serie.fotoUrl == null) ? 'Tomar foto' : 'Cambiar foto'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: subiendoFoto ? null : () => Navigator.pop(ctx),
                child: const Text('Cancelar', style: TextStyle(color: AppColors.textSecondary)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.accent),
                onPressed: subiendoFoto
                    ? null
                    : () async {
                        final serieActualizada = NumeroSerie(
                          id: serie.id,
                          productoId: serie.productoId,
                          codigoSerial: serialController.text.trim(),
                          estado: estadoSeleccionado,
                          fechaIngreso: serie.fechaIngreso,
                        );
                        await ref.read(numerosSerieProvider.notifier).actualizarNumeroSerie(serieActualizada);

                        if (nuevaFoto != null && serie.id != null) {
                          setStateDialog(() => subiendoFoto = true);
                          try {
                            await imageUploadService.uploadNumeroSerieFoto(
                              numeroSerieId: serie.id!,
                              file: nuevaFoto!,
                            );
                          } catch (_) {
                            // El serial ya se actualizó; si solo falla la foto, no bloqueamos el cierre.
                          }
                          await ref.read(numerosSerieProvider.notifier).cargarNumerosSerie();
                        }

                        if (ctx.mounted) Navigator.pop(ctx);
                      },
                child: subiendoFoto
                    ? const SizedBox(
                        width: 16, height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.onAccent),
                      )
                    : const Text('Actualizar'),
              ),
            ],
          );
        }
      ),
    );
  }

  void _confirmarEliminacion(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('¿Eliminar Serial?', style: TextStyle(color: AppColors.error)),
        content: const Text('Esta acción no se puede deshacer. ¿Estás seguro?', style: TextStyle(color: AppColors.textPrimary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () async {
              await ref.read(numerosSerieProvider.notifier).eliminarNumeroSerie(id);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(numerosSerieProvider);

    final filtrados = state.numeros.where((s) {
      final coincideBusqueda = s.codigoSerial.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                               s.productoId.toString().contains(_searchQuery);
      final coincideEstado = _filtroEstado == 'Todos' || s.estado == _filtroEstado;

      return coincideBusqueda && coincideEstado;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _mostrarDialogoCreacionManual(context),
        backgroundColor: AppColors.accent,
        icon: const Icon(Icons.add, color: AppColors.onAccent),
        label: const Text('Ajuste Manual', style: TextStyle(color: AppColors.onAccent, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Inventario Físico (Series)', style: TextStyle(color: AppColors.textPrimary, fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),

                TextField(
                  decoration: InputDecoration(
                    hintText: 'Buscar por serial o ID...',
                    prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
                    filled: true,
                    fillColor: AppColors.surface2,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                  style: const TextStyle(color: AppColors.textPrimary),
                  onChanged: (val) => setState(() => _searchQuery = val),
                ),
                const SizedBox(height: 12),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _opcionesFiltro.map((filtro) {
                      final isSelected = _filtroEstado == filtro;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(filtro, style: TextStyle(
                            color: isSelected ? AppColors.onAccent : AppColors.textSecondary,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          )),
                          selected: isSelected,
                          selectedColor: AppColors.accent,
                          backgroundColor: AppColors.surface2,
                          showCheckmark: false,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          onSelected: (selected) {
                            if (selected) setState(() => _filtroEstado = filtro);
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Builder(builder: (_) {
              if (state.isLoading && state.numeros.isEmpty) {
                return const Center(child: CircularProgressIndicator(color: AppColors.accent));
              }
              if (state.error != null && state.numeros.isEmpty) {
                return Center(child: Text(state.error!, style: const TextStyle(color: AppColors.error)));
              }
              if (filtrados.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.qr_code_scanner, size: 48, color: AppColors.textSecondary.withValues(alpha: 0.5)),
                      const SizedBox(height: 12),
                      const Text('No se encontraron seriales.', style: TextStyle(color: AppColors.textSecondary, fontSize: 16)),
                    ],
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: filtrados.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final serie = filtrados[i];
                  final isDisponible = serie.estado == 'DISPONIBLE';

                  return Card(
                    color: AppColors.surface,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: AppColors.border)),
                    child: ListTile(
                      leading: serie.fotoUrl != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                serie.fotoUrl!,
                                width: 40,
                                height: 40,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(Icons.qr_code, color: AppColors.accent),
                              ),
                            )
                          : const Icon(Icons.qr_code, color: AppColors.accent),
                      title: Text(serie.codigoSerial, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
                      subtitle: Text('Producto ID: ${serie.productoId}', style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: isDisponible ? AppColors.success.withValues(alpha: 0.1) : AppColors.error.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(serie.estado, style: TextStyle(color: isDisponible ? AppColors.success : AppColors.error, fontSize: 11, fontWeight: FontWeight.bold)),
                          ),
                          PopupMenuButton<String>(
                            icon: const Icon(Icons.more_vert, color: AppColors.textSecondary),
                            color: AppColors.surface2,
                            onSelected: (val) {
                              if (val == 'editar') _mostrarDialogoEdicion(context, serie);
                              if (val == 'eliminar' && serie.id != null) _confirmarEliminacion(context, serie.id!);
                            },
                            itemBuilder: (ctx) => [
                              const PopupMenuItem(value: 'editar', child: Text('Editar', style: TextStyle(color: AppColors.textPrimary))),
                              const PopupMenuItem(value: 'eliminar', child: Text('Eliminar', style: TextStyle(color: AppColors.error))),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}