import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../theme/etiqora_theme.dart';

class AppErrorBoundary {
  static void install() {
    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      if (kDebugMode) {
        debugPrint('Etiqora UI error: ${details.exceptionAsString()}');
      }
    };

    ErrorWidget.builder = (FlutterErrorDetails details) {
      return SafeErrorView(
        message: kDebugMode
            ? details.exceptionAsString()
            : 'Something went wrong while displaying this section. Please try again.',
      );
    };
  }
}

class SafeErrorView extends StatelessWidget {
  const SafeErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: EtiqoraColors.ivory,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: EtiqoraColors.surface,
              borderRadius: BorderRadius.circular(EtiqoraRadii.lg),
              border: Border.all(color: EtiqoraColors.hairline),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: EtiqoraColors.terracotta.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.error_outline_rounded,
                    color: EtiqoraColors.terracotta,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Oops — unable to load this view',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: EtiqoraColors.midnightInk,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: EtiqoraColors.mutedSlate,
                    height: 1.45,
                  ),
                ),
                if (onRetry != null) ...[
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text('Try Again'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
