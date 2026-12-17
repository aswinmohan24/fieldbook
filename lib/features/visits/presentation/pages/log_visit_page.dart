import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:fieldbook/core/di/injection_container.dart';
import 'package:fieldbook/core/theme/app_colors.dart';
import 'package:fieldbook/core/widgets/app_toast.dart';
import 'package:fieldbook/features/visits/data/repositories/visit_repository.dart';
import 'package:fieldbook/features/visits/presentation/bloc/visit_cubit.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:fieldbook/features/visits/domain/entities/visit.dart' as domain;

class LogVisitPage extends StatefulWidget {
  const LogVisitPage({super.key});
  @override
  State<LogVisitPage> createState() => _LogVisitPageState();
}

class _LogVisitPageState extends State<LogVisitPage> {
  final _formKey = GlobalKey<FormState>();
  final _shop = TextEditingController(), _note = TextEditingController();
  domain.VisitOutcome? _outcome;
  XFile? _photo;
  bool _submitting = false;
  @override
  void dispose() {
    _shop.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    try {
      final result = await ImagePicker().pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1200,
      );
      if (result != null && mounted) setState(() => _photo = result);
    } catch (_) {
      if (mounted) {
        SnackBarFailure(
          messageText:
              'Could not open the image picker. Check photo permissions.',
        ).show();
      }
    }
  }

  Future<String?> _persistPhoto() async {
    if (_photo == null) return null;
    final directory = await getApplicationDocumentsDirectory();
    final file = File(
      '${directory.path}/visit_${DateTime.now().microsecondsSinceEpoch}.jpg',
    );
    await File(_photo!.path).copy(file.path);
    return file.path;
  }

  Future<void> _save(BuildContext context) async {
    if (!_formKey.currentState!.validate() || _outcome == null) {
      setState(() {});
      return;
    }
    if (_submitting) return;
    setState(() => _submitting = true);
    final cubit = context.read<VisitsCubit>();
    try {
      await cubit.save(
        shopName: _shop.text.trim(),
        outcome: _outcome!,
        note: _note.text.trim(),
        photoPath: await _persistPhoto(),
      );
      if (!context.mounted) return;
      if (cubit.state.error == null) {
        context.pop();
        SnackBarSuccess(messageText: 'Visit saved locally').show();
      } else {
        SnackBarFailure(
          messageText: 'Could not save the visit. Please retry.',
        ).show();
      }
    } catch (_) {
      if (context.mounted) {
        SnackBarFailure(
          messageText: 'Could not save the photo. Please retry.',
        ).show();
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _showPhotoSourceSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add shop photo',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Choose how you want to add a photo of the shop front.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _PhotoSourceOption(
                    icon: Icons.camera_alt_outlined,
                    title: 'Camera',
                    subtitle: 'Take a new photo',
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      _pick(ImageSource.camera);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _PhotoSourceOption(
                    icon: Icons.photo_library_outlined,
                    title: 'Gallery',
                    subtitle: 'Choose existing photo',
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      _pick(ImageSource.gallery);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => VisitsCubit(getIt<VisitRepository>(), getIt()),
    child: Builder(
      builder: (context) => Scaffold(
        appBar: AppBar(
          title: const Text('Log visit'),
          leading: IconButton(
            onPressed: () => context.pop(),
            tooltip: 'Back',
            icon: const Icon(Icons.chevron_left_rounded, size: 30),
          ),
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SafeArea(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    'Capture the details while they’re fresh.',
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _shop,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Shop name',
                      prefixIcon: Icon(Icons.storefront_outlined),
                      prefixIconConstraints: BoxConstraints(
                        minWidth: 48,
                        minHeight: 48,
                      ),
                    ),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Enter a shop name'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<domain.VisitOutcome>(
                    initialValue: _outcome,
                    decoration: const InputDecoration(
                      labelText: 'Visit outcome',
                      prefixIcon: Icon(Icons.flag_outlined),
                      prefixIconConstraints: BoxConstraints(
                        minWidth: 48,
                        minHeight: 48,
                      ),
                    ),
                    items: domain.VisitOutcome.values
                        .map(
                          (o) =>
                              DropdownMenuItem(value: o, child: Text(o.label)),
                        )
                        .toList(),
                    onChanged: (value) => setState(() => _outcome = value),
                    validator: (_) =>
                        _outcome == null ? 'Select an outcome' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _note,
                    minLines: 4,
                    maxLines: 6,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: const InputDecoration(
                      hintText: "Note (optional)",

                      prefixIconConstraints: BoxConstraints(
                        minWidth: 48,
                        minHeight: 48,
                      ),
                      contentPadding: EdgeInsets.all(16),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (_photo != null)
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(
                            File(_photo!.path),
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          right: 8,
                          top: 8,
                          child: IconButton.filled(
                            onPressed: () => setState(() => _photo = null),
                            icon: const Icon(Icons.close),
                          ),
                        ),
                      ],
                    )
                  else
                    OutlinedButton.icon(
                      onPressed: _showPhotoSourceSheet,
                      icon: const Icon(Icons.add_a_photo_outlined),
                      label: const Text('Add shop photo'),
                    ),
                  const SizedBox(height: 28),
                  BlocBuilder<VisitsCubit, VisitsState>(
                    builder: (context, state) => FilledButton.icon(
                      onPressed: state.saving || _submitting
                          ? null
                          : () => _save(context),
                      icon: state.saving
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.check_rounded),
                      label: Text(
                        state.saving ? 'Saving locally…' : 'Save visit',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _PhotoSourceOption extends StatelessWidget {
  const _PhotoSourceOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: AppColors.primary),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      );
}
