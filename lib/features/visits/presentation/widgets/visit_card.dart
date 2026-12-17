import 'dart:io';

import 'package:fieldbook/core/theme/app_colors.dart';
import 'package:fieldbook/features/visits/domain/entities/visit.dart' as domain;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class VisitCard extends StatelessWidget {
  const VisitCard({super.key, required this.visit, required this.onDelete});

  final domain.Visit visit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final sync = _syncStyle(visit.syncStatus);
    final outcomeColor = _outcomeColor(visit.outcome);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      shadowColor: AppColors.cardShadow,
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.subtleBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 15, 15, 11),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _ShopImage(path: visit.photoPath),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          visit.shopName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (visit.note.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                width: 2,
                                height: 15,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  visit.note,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                _StatusPill(
                  icon: sync.icon,
                  label: sync.label,
                  color: sync.color,
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: SizedBox(
                    width: 28,
                    height: 24,
                    child: IconButton(
                      onPressed: onDelete,
                      tooltip: 'Delete visit',
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(
                        width: 28,
                        height: 24,
                      ),
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: AppColors.error,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.only(top: 9),
              child: Divider(height: 1, color: AppColors.subtleBorder),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.schedule_rounded,
                  size: 13,
                  color: AppColors.textMuted,
                ),
                const SizedBox(width: 4),
                Text(
                  DateFormat('h:mm a').format(visit.createdAt),
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 16),
                Icon(
                  Icons.calendar_today_outlined,
                  size: 12,
                  color: AppColors.textMuted,
                ),
                const SizedBox(width: 4),
                Text(
                  DateFormat('d MMM yyyy').format(visit.createdAt),
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                _OutcomePill(label: visit.outcome.label, color: outcomeColor),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _outcomeColor(domain.VisitOutcome outcome) => switch (outcome) {
    domain.VisitOutcome.interested => AppColors.success,
    domain.VisitOutcome.orderPlaced => AppColors.primary,
    domain.VisitOutcome.followUpRequired => AppColors.warning,
    domain.VisitOutcome.notInterested => AppColors.textSecondary,
    domain.VisitOutcome.shopClosed => AppColors.error,
  };

  ({Color color, IconData icon, String label}) _syncStyle(
    domain.SyncStatus status,
  ) => switch (status) {
    domain.SyncStatus.synced => (
      color: AppColors.success,
      icon: Icons.cloud_done_outlined,
      label: 'Synced',
    ),
    domain.SyncStatus.failed => (
      color: AppColors.error,
      icon: Icons.cloud_off_outlined,
      label: 'Failed',
    ),
    domain.SyncStatus.syncing => (
      color: AppColors.warning,
      icon: Icons.sync_rounded,
      label: 'Syncing',
    ),
    domain.SyncStatus.pending => (
      color: AppColors.textSecondary,
      icon: Icons.schedule_send_outlined,
      label: 'Pending',
    ),
  };
}

class _ShopImage extends StatelessWidget {
  const _ShopImage({required this.path});

  final String? path;

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(11),
      ),
      child: const Icon(
        Icons.storefront_outlined,
        color: AppColors.primary,
        size: 21,
      ),
    );
    if (path == null) return placeholder;
    return ClipRRect(
      borderRadius: BorderRadius.circular(11),
      child: Image.file(File(path!), width: 42, height: 42, fit: BoxFit.cover),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .05),
      borderRadius: BorderRadius.circular(7),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 9.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class _OutcomePill extends StatelessWidget {
  const _OutcomePill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .1),
      borderRadius: BorderRadius.circular(7),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.flag_outlined, size: 12, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 9.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
