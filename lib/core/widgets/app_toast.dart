import 'package:flutter/material.dart';
import 'package:fieldbook/core/theme/app_colors.dart';
import 'package:toastification/toastification.dart';

class SnackBarSuccess {
  final String messageText;

  SnackBarSuccess({required this.messageText});

  void show() {
    _AppToast.showPremiumToast(
      title: "Success!",
      message: messageText,
      icon: Icons.check_rounded,
      color: AppColors.success,
    );
  }
}

class SnackBarFailure {
  final String messageText;

  SnackBarFailure({required this.messageText});

  void show() {
    _AppToast.showPremiumToast(
      title: "Failed!",
      message: messageText,
      icon: Icons.priority_high_rounded,
      color: AppColors.error,
    );
  }
}

class _AppToast {
  static void showPremiumToast({
    required String title,
    required String message,
    required IconData icon,
    required Color color,
  }) {
    toastification.showCustom(
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 3),
      animationDuration: const Duration(milliseconds: 350),
      builder: (context, holder) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _ToastCard(
            title: title,
            message: message,
            icon: icon,
            color: color,
            onDismiss: () => toastification.dismiss(holder),
          ),
        );
      },
    );
  }
}

class _ToastCard extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final Color color;
  final VoidCallback onDismiss;

  const _ToastCard({
    required this.title,
    required this.message,
    required this.icon,
    required this.color,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        constraints: const BoxConstraints(maxWidth: 520),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.surface,
              Color.lerp(AppColors.surface, color, 0.10)!,
            ],
          ),
          border: Border.all(color: color.withValues(alpha: .28)),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: color.withAlpha(50),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Container(
                margin: const EdgeInsets.all(3),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: AppColors.onPrimary.withValues(alpha: .18),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: AppColors.onPrimary, size: 15),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    message,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                      height: 1.3,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: onDismiss,
              behavior: HitTestBehavior.opaque,
              child: const Padding(
                padding: EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.close_rounded,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
