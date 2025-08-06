import 'package:flutter/material.dart';

enum LoadingType {
  circular,
  gif,
  lottie,
  custom,
}

class LoadingHelper {
  static OverlayEntry? _overlayEntry;
  static bool _isLoading = false;

  /// Show loading overlay with different types
  static void showLoading(
      BuildContext context, {
        LoadingType type = LoadingType.circular,
        String? gifAsset,
        String? message,
        Color backgroundColor = Colors.black54,
        bool barrierDismissible = false,
      }) {
    if (_isLoading) return;

    _isLoading = true;
    _overlayEntry = OverlayEntry(
      builder: (context) => LoadingOverlay(
        type: type,
        gifAsset: gifAsset,
        message: message,
        backgroundColor: backgroundColor,
        barrierDismissible: barrierDismissible,
        onDismiss: () => hideLoading(),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  /// Hide loading overlay
  static void hideLoading() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
      _isLoading = false;
    }
  }

  /// Check if currently loading
  static bool get isLoading => _isLoading;

  /// Show loading for button with gif
  static Widget buildButtonLoading({
    LoadingType type = LoadingType.circular,
    String? gifAsset,
    String text = 'Loading...',
    Color color = Colors.white,
    double size = 16,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: buildLoadingWidget(
            type: type,
            gifAsset: gifAsset,
            size: size,
            color: color,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(color: color),
        ),
      ],
    );
  }

  /// Build different types of loading widgets
  static Widget buildLoadingWidget({
     LoadingType type = LoadingType.circular,
    String? gifAsset = 'assets/gif/loader.gif',
    double size = 80,
    Color color = Colors.blue,
  }) {
    switch (type) {
      case LoadingType.gif:
        return gifAsset != null
            ? Image.asset(
          gifAsset,
          width: size,
          height: size,
          fit: BoxFit.contain,
        )
            : CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        );
      case LoadingType.circular:
        return CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        );
      case LoadingType.lottie:
      // You can add Lottie animation here if you have the package
        return CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        );
      case LoadingType.custom:
        return _buildCustomLoader(size: size, color: color);
    }
  }

  /// Custom loading animation
  static Widget _buildCustomLoader({double size = 24, Color color = Colors.blue}) {
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        duration: const Duration(seconds: 1),
        tween: Tween(begin: 0.0, end: 1.0),
        builder: (context, value, child) {
          return Transform.rotate(
            angle: value * 2 * 3.141592653589793,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [color, color.withOpacity(0.1)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          );
        },
        onEnd: () {
          // Restart animation
        },
      ),
    );
  }

  /// Show loading dialog with gif
  static Future<T?> showLoadingDialog<T>(
      BuildContext context, {
        LoadingType type = LoadingType.gif,
        String? gifAsset,
        String? title,
        String? message,
        bool barrierDismissible = false,
      }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => LoadingDialog(
        type: type,
        gifAsset: gifAsset,
        title: title,
        message: message,
      ),
    );
  }
}

/// Loading Overlay Widget
class LoadingOverlay extends StatelessWidget {
  final LoadingType type;
  final String? gifAsset;
  final String? message;
  final Color backgroundColor;
  final bool barrierDismissible;
  final VoidCallback? onDismiss;

  const LoadingOverlay({
    Key? key,
    required this.type,
    this.gifAsset,
    this.message,
    this.backgroundColor = Colors.black54,
    this.barrierDismissible = false,
    this.onDismiss,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      child: GestureDetector(
        onTap: barrierDismissible ? onDismiss : null,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 60,
                    height: 60,
                    child: LoadingHelper.buildLoadingWidget(
                      type: type,
                      gifAsset: gifAsset,
                      size: 60,
                    ),
                  ),
                  if (message != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      message!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Loading Dialog Widget
class LoadingDialog extends StatelessWidget {
  final LoadingType type;
  final String? gifAsset;
  final String? title;
  final String? message;

  const LoadingDialog({
    Key? key,
    required this.type,
    this.gifAsset = 'assets/gif/loader.gif',
    this.title,
    this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: LoadingHelper.buildLoadingWidget(
              type: type,
              gifAsset: gifAsset,
              size: 80,
            ),
          ),
          const SizedBox(height: 16),
          if (title != null)
            Text(
              title!,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          if (title != null && message != null) const SizedBox(height: 8),
          if (message != null)
            Text(
              message!,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }
}

/// Extension for easy access
extension LoadingContext on BuildContext {
  void showGifLoading({
    String? gifAsset = 'assets/gif/loading.gif',
    String? message,
  }) {
    LoadingHelper.showLoading(
      this,
      type: LoadingType.gif,
      gifAsset: gifAsset,
      message: message,
    );
  }

  void hideLoading() {
    LoadingHelper.hideLoading();
  }
}

/// Pre-defined loading configurations
class LoadingConfig {
  static const String defaultLoadingGif = 'assets/gif/loading.gif';
  static const String submitLoadingGif = 'assets/gif/loading.gif';
  static const String fetchLoadingGif = 'assets/gif/loading.gif';

  static void showSubmitLoading(BuildContext context) {
    LoadingHelper.showLoading(
      context,
      type: LoadingType.gif,
      gifAsset: submitLoadingGif,
      message: 'Submitting your request...',
    );
  }

  static void showFetchLoading(BuildContext context) {
    LoadingHelper.showLoading(
      context,
      type: LoadingType.gif,
      gifAsset: fetchLoadingGif,
      message: 'Loading data...',
    );
  }
}