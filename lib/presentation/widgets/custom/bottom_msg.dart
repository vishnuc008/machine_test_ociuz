import 'package:flutter/material.dart';
import 'package:machine_test_ociuz/presentation/themes/app_colors.dart';

void showStyledBottomMessage(
  BuildContext context,
  String title,
  String message, {
  bool isSuccess = true,
  bool isWarning = false,
  bool showOnTop = true,
  Duration duration = const Duration(seconds: 3),
  VoidCallback? onTap,
}) {
  final overlay = Overlay.of(context);
  final mediaQuery = MediaQuery.of(context);
  final width = mediaQuery.size.width;

  // Determine message type and colors
  Color backgroundColor;
  Color iconColor;
  IconData icon;
  Color titleColor;
  Color messageColor;

  if (isWarning) {
    backgroundColor = Color(0xFFFFFBF0);
    iconColor = Color(0xFFFFA000);
    icon = Icons.warning_amber_rounded;
    titleColor = Color(0xFF7A5A00);
    messageColor = Color(0xFF9C7E2E);
  } else if (isSuccess) {
    backgroundColor = Color(0xFFF0FFF4);
    iconColor = Color(0xFF38A169);
    icon = Icons.check_circle_rounded;
    titleColor = Color(0xFF2D5C3E);
    messageColor = Color(0xFF4A7C5A);
  } else {
    backgroundColor = Color(0xFFFFF5F5);
    iconColor = Color(0xFFE53E3E);
    icon = Icons.error_outline_rounded;
    titleColor = Color(0xFF742A2A);
    messageColor = Color(0xFF9B5C5C);
  }

  final overlayEntry = OverlayEntry(
    builder: (context) {
      return AnimatedPositioned(
        duration: Duration(milliseconds: 300),
        top: showOnTop ? mediaQuery.padding.top + 20 : null,
        bottom: showOnTop ? null : mediaQuery.padding.bottom + 20,
        left: width * 0.05,
        right: width * 0.05,
        child: Material(
          color: Colors.transparent,
          child: TweenAnimationBuilder(
            duration: Duration(milliseconds: 400),
            tween: Tween<double>(begin: 0, end: 1),
            builder: (context, double value, child) {
              return Transform.translate(
                offset: Offset(0, (1 - value) * 100),
                child: Opacity(opacity: value, child: child),
              );
            },
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: Offset(0, 4),
                      spreadRadius: 1,
                    ),
                  ],
                  border: Border.all(
                    color: iconColor.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    // Icon Container
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: iconColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, color: iconColor, size: 24),
                    ),

                    SizedBox(width: 12),

                    // Content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: titleColor,
                              fontSize: 16,
                              letterSpacing: -0.2,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            message,
                            style: TextStyle(
                              color: messageColor,
                              fontSize: 14,
                              height: 1.4,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );

  // Insert the overlay
  overlay.insert(overlayEntry);

  // Auto remove after duration
  Future.delayed(duration).then((_) {
    if (overlayEntry.mounted) {
      overlayEntry.remove();
    }
  });
}

// Alternative with different styles:

void showGradientMessage(
  BuildContext context,
  String title,
  String message, {
  bool showOnTop = true,
  GradientType gradientType = GradientType.success,
}) {
  final overlay = Overlay.of(context);
  final mediaQuery = MediaQuery.of(context);
  final width = mediaQuery.size.width;

  // Define gradients based on type
  Gradient gradient;
  IconData icon;
  Color textColor;

  switch (gradientType) {
    case GradientType.success:
      gradient = LinearGradient(
        colors: [Color(0xFF4CAF50), Color(0xFF45a049)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      );
      icon = Icons.check_circle_rounded;
      textColor = Colors.white;
      break;
    case GradientType.error:
      gradient = LinearGradient(
        colors: [Color(0xFFF44336), Color(0xFFda190b)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      );
      icon = Icons.error_rounded;
      textColor = Colors.white;
      break;
    case GradientType.warning:
      gradient = LinearGradient(
        colors: [Color(0xFFFF9800), Color(0xFFF57C00)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      );
      icon = Icons.warning_rounded;
      textColor = Colors.white;
      break;
    case GradientType.info:
      gradient = LinearGradient(
        colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      );
      icon = Icons.info_rounded;
      textColor = Colors.white;
      break;
  }

  final overlayEntry = OverlayEntry(
    builder: (context) {
      return AnimatedPositioned(
        duration: Duration(milliseconds: 500),
        top: showOnTop ? mediaQuery.padding.top + 20 : null,
        bottom: showOnTop ? null : mediaQuery.padding.bottom + 20,
        left: width * 0.05,
        right: width * 0.05,
        child: Material(
          color: Colors.transparent,
          child: TweenAnimationBuilder(
            duration: Duration(milliseconds: 600),
            tween: Tween<double>(begin: 0, end: 1),
            builder: (context, double value, child) {
              return Transform.scale(
                scale: 0.9 + (value * 0.1),
                child: Opacity(opacity: value, child: child),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 25,
                    offset: Offset(0, 8),
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Icon(icon, color: textColor, size: 28),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                title,
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: textColor,
                                  fontSize: 18,
                                  letterSpacing: -0.2,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                message,
                                style: TextStyle(
                                  color: textColor.withOpacity(0.9),
                                  fontSize: 14,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Progress Bar
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: TweenAnimationBuilder(
                      duration: Duration(seconds: 3),
                      tween: Tween<double>(begin: 1, end: 0),
                      builder: (context, double value, child) {
                        return LinearProgressIndicator(
                          value: value,
                          backgroundColor: Colors.transparent,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            textColor.withOpacity(0.3),
                          ),
                          minHeight: 3,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );

  overlay.insert(overlayEntry);

  Future.delayed(Duration(seconds: 3)).then((_) {
    if (overlayEntry.mounted) {
      overlayEntry.remove();
    }
  });
}

enum GradientType { success, error, warning, info }

// Simple usage examples:
void showSuccessMessage(
  BuildContext context,
  String message, {
  String title = "Success!",
}) {
  showStyledBottomMessage(context, title, message, isSuccess: true);
}

void showErrorMessage(
  BuildContext context,
  String message, {
  String title = "Error",
}) {
  showStyledBottomMessage(context, title, message, isSuccess: false);
}

void showWarningMessage(
  BuildContext context,
  String message, {
  String title = "Warning",
}) {
  showStyledBottomMessage(context, title, message, isWarning: true);
}

void showInfoMessage(
  BuildContext context,
  String message, {
  String title = "Info",
}) {
  showGradientMessage(context, title, message, gradientType: GradientType.info);
}
