import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class DraggableFab extends StatefulWidget {
  final VoidCallback onTap;
  final double? parentWidth;
  final double? parentHeight;

  const DraggableFab({
    super.key,
    required this.onTap,
    this.parentWidth,
    this.parentHeight,
  });

  @override
  State<DraggableFab> createState() => _DraggableFabState();
}

class _DraggableFabState extends State<DraggableFab>
    with SingleTickerProviderStateMixin {
  Offset? _position;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final parentWidth = widget.parentWidth ?? size.width;
    final parentHeight = widget.parentHeight ?? size.height;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final bottomOffset = 100.0 + bottomPadding;
    const fabSize = 56.0;

    // Default position: bottom-right
    _position ??= Offset(
      parentWidth - fabSize - 16,
      parentHeight - fabSize - bottomOffset,
    );

    return Positioned(
      left: _position!.dx,
      top: _position!.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            double newX = _position!.dx + details.delta.dx;
            double newY = _position!.dy + details.delta.dy;

            // Clamp positions to stay inside safe screen boundaries
            newX = newX.clamp(12.0, parentWidth - fabSize - 12.0);
            newY = newY.clamp(80.0, parentHeight - fabSize - bottomOffset);

            _position = Offset(newX, newY);
          });
        },
        child: AnimatedBuilder(
          animation: _pulseController,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // Pulse Ring Effect (animate scale & opacity)
                Positioned(
                  child: Container(
                    width: fabSize + (_pulseController.value * 18),
                    height: fabSize + (_pulseController.value * 18),
                    decoration: BoxDecoration(
                      color: const Color(
                        0xFFD946EF,
                      ).withOpacity((1.0 - _pulseController.value) * 0.45),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                // Main Gradient Floating Button
                Container(
                  width: fabSize,
                  height: fabSize,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF8B5CF6),
                        Color(0xFFD946EF),
                        Color(0xFFEC4899),
                      ], // violet to fuchsia to pink
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFD946EF).withOpacity(0.55),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                    border: Border.all(
                      color: Colors.white.withOpacity(0.6),
                      width: 2,
                    ),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: widget.onTap,
                      customBorder: const CircleBorder(),
                      child: const Center(
                        child: Icon(
                          LucideIcons.plus,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
