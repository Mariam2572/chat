import 'package:flutter/material.dart';
import 'package:chat/widgets/custom_toast.dart';

class ToastService {
  static void showSuccess(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    _showToast(context, message, ToastType.success, duration);
  }

  static void showError(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 4),
  }) {
    _showToast(context, message, ToastType.error, duration);
  }

  static void showWarning(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    _showToast(context, message, ToastType.warning, duration);
  }

  static void _showToast(
    BuildContext context,
    String message,
    ToastType type,
    Duration duration,
  ) {
    final overlay = Overlay.of(context);
    if (!context.mounted) return;

    final overlayEntry = OverlayEntry(
      builder: (context) => CustomToast(
        message: message,
        type: type,
        duration: duration,
      ),
    );

    overlay.insert(overlayEntry);
  }
}
