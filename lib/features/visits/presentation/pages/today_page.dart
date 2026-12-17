import 'package:fieldbook/core/di/injection_container.dart';
import 'package:fieldbook/core/network/network_info.dart';
import 'package:fieldbook/core/theme/app_colors.dart';
import 'package:fieldbook/core/widgets/app_toast.dart';
import 'package:fieldbook/features/visits/data/repositories/visit_repository.dart';
import 'package:fieldbook/features/visits/domain/entities/visit.dart' as domain;
import 'package:fieldbook/features/visits/presentation/bloc/visit_cubit.dart';
import 'package:fieldbook/features/visits/presentation/widgets/visit_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class TodayPage extends StatelessWidget {
  const TodayPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => VisitsCubit(getIt<VisitRepository>(), getIt()),
    child: const _TodayView(),
  );
}

class _TodayView extends StatelessWidget {
  const _TodayView();

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.surface,
    floatingActionButton: _CreateVisitButton(
      onPressed: () => context.push('/log'),
    ),
    body: BlocBuilder<VisitsCubit, VisitsState>(
      builder: (context, state) {
        final pending = state.visits
            .where((visit) => visit.syncStatus != domain.SyncStatus.synced)
            .length;
        return RefreshIndicator(
          onRefresh: context.read<VisitsCubit>().retry,
          child: ListView(
            padding: const EdgeInsets.only(bottom: 100),
            children: [
              StreamBuilder<bool>(
                stream: getIt<NetworkInfo>().status,
                initialData: getIt<NetworkInfo>().isConnected,
                builder: (context, snapshot) => _VisitHero(
                  connected: snapshot.data ?? false,
                  visitCount: state.visits.length,
                  pendingCount: pending,
                  onSync: context.read<VisitsCubit>().retry,
                ),
              ),
              _VisitsContent(state: state),
            ],
          ),
        );
      },
    ),
  );
}

class _VisitHero extends StatelessWidget {
  const _VisitHero({
    required this.connected,
    required this.visitCount,
    required this.pendingCount,
    required this.onSync,
  });
  final bool connected;
  final int visitCount;
  final int pendingCount;
  final VoidCallback onSync;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(20, 52, 20, 22),
    decoration: const BoxDecoration(
      color: AppColors.primary,
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Today’s visits',
                style: TextStyle(
                  color: AppColors.onPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            IconButton(
              onPressed: onSync,
              tooltip: 'Sync visits',
              style: IconButton.styleFrom(
                backgroundColor: AppColors.primaryOverlay,
                foregroundColor: AppColors.onPrimary,
              ),
              icon: const Icon(Icons.sync_rounded),
            ),
          ],
        ),
        Text(
          DateFormat('EEEE, d MMMM').format(DateTime.now()),
          style: const TextStyle(color: AppColors.heroText, fontSize: 13),
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '$visitCount',
              style: const TextStyle(
                color: AppColors.onPrimary,
                fontSize: 42,
                height: 1,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 9, bottom: 4),
              child: Text(
                'visits recorded today',
                style: TextStyle(color: AppColors.heroText, fontSize: 13),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.onPrimary.withValues(alpha: .14),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Icon(
                connected ? Icons.wifi_rounded : Icons.wifi_off_rounded,
                color: connected ? AppColors.successSoft : AppColors.errorSoft,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  connected
                      ? 'Connected · Ready to sync'
                      : 'Offline · Saved locally',
                  style: const TextStyle(
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '$pendingCount pending',
                style: const TextStyle(
                  color: AppColors.heroText,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _VisitsContent extends StatelessWidget {
  const _VisitsContent({required this.state});

  final VisitsState state;

  @override
  Widget build(BuildContext context) => Container(
    constraints: BoxConstraints(
      minHeight: MediaQuery.sizeOf(context).height - 170,
    ),
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
    color: AppColors.surface,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Recent visits',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const Spacer(),
            Text(
              '${state.visits.length} total',
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        if (state.error != null) ...[
          const SizedBox(height: 12),
          Text(state.error!, style: const TextStyle(color: AppColors.error)),
        ],
        if (state.loading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: CircularProgressIndicator(),
            ),
          )
        else if (state.visits.isEmpty)
          const _EmptyState()
        else ...[
          const SizedBox(height: 14),
          ...state.visits.map(
            (visit) => VisitCard(
              visit: visit,
              onDelete: () => _confirmDelete(context, visit),
            ),
          ),
        ],
      ],
    ),
  );

  Future<void> _confirmDelete(BuildContext context, domain.Visit visit) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete visit?'),
        content: Text('Remove the visit recorded for ${visit.shopName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (shouldDelete != true || !context.mounted) return;
    final deleted = await context.read<VisitsCubit>().delete(visit);
    if (!context.mounted) return;
    if (deleted) {
      SnackBarSuccess(messageText: 'Visit deleted').show();
    } else {
      SnackBarFailure(messageText: 'Could not delete the visit.').show();
    }
  }
}

class _CreateVisitButton extends StatelessWidget {
  const _CreateVisitButton({required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: 'Create Visit',
    child: Material(
      color: AppColors.transparent,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: Ink(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.heroAccent, AppColors.primaryDark],
            ),
            boxShadow: const [
              BoxShadow(
                color: AppColors.primaryShadow,
                blurRadius: 14,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.edit_outlined,
              color: AppColors.onPrimary,
              size: 26,
            ),
          ),
        ),
      ),
    ),
  );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.only(top: 55),
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.route_outlined, size: 54, color: AppColors.primary),
          SizedBox(height: 14),
          Text(
            'No visits yet',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 6),
          Text('Your visits will appear here.'),
        ],
      ),
    ),
  );
}
