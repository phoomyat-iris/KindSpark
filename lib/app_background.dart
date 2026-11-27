import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_theme.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({
    super.key,
    required this.child,
    this.maxWidth = 430,
    this.showBackButton = true,
    this.actions,
  });

  final Widget child;
  final double maxWidth;
  final bool showBackButton;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    final showBackArrow = showBackButton && canPop;
    final hasActions = actions != null && actions!.isNotEmpty;
    final showAppBar = showBackArrow || hasActions;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: showAppBar
          ? AppBar(
              leading: showBackArrow
                  ? IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.of(context).pop(),
                    )
                  : null,
              actions: actions,
            )
          : null,
      body: Stack(
        children: [
          
          Positioned(
            top: -60,
            left: -60,
            child: _blob(180, AppColors.softPink.withOpacity(0.9)),
          ),
          Positioned(
            top: -20,
            right: -80,
            child: _blob(160, AppColors.softPink.withOpacity(0.6)),
          ),
          
          Positioned(
            bottom: -80,
            left: -60,
            child: _blob(220, AppColors.softPink.withOpacity(0.9)),
          ),
          Positioned(
            bottom: -40,
            right: -40,
            child: _blob(140, AppColors.primaryPink.withOpacity(0.35)),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _blob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

