import 'package:flutter/material.dart';

class AppLoadingIndicator extends StatelessWidget {
  final String? message;
  final double size;
  final bool showText;

  const AppLoadingIndicator({
    super.key,
    this.message,
    this.size = 50,
    this.showText = true,
  });

  static const double _desktopBreakpoint = 800;
  static const String _defaultMessage = "Memuat data terbaru...";

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > _desktopBreakpoint;
    final indicatorSize = isDesktop ? size + 20 : size;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: indicatorSize,
            width: indicatorSize,
            child: CircularProgressIndicator(
              strokeWidth: isDesktop ? 5 : 4,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          if (showText) ...[
            const SizedBox(height: 20),
            Text(
              message ?? _defaultMessage,
              textAlign: TextAlign.center,
              style: size != 50
                  ? Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      )
                  : Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
            ),
            const SizedBox(height: 4),
            Text(
              "Harap tunggu sebentar...",
              textAlign: TextAlign.center,
              style: size != 50
                  ? Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.color
                            ?.withOpacity(0.7),
                      )
                  : Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.color
                            ?.withOpacity(0.7),
                      ),
            ),
          ]
        ],
      ),
    );
  }
}
