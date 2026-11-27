import 'package:flutter/material.dart';

/// Lightweight pulsing skeleton loader for peer/chat lists.
class SkeletonLoader extends StatefulWidget {
  const SkeletonLoader({super.key, this.height = 68, this.count = 3});

  final double height;
  final int count;

  @override
  State<SkeletonLoader> createState() => _SkeletonLoaderState();
}

class _SkeletonLoaderState extends State<SkeletonLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final alpha = 0.05 + (_controller.value * 0.07);
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: widget.count,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, __) => Container(
            height: widget.height,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(alpha),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        );
      },
    );
  }
}
