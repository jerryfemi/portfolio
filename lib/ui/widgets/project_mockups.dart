import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme.dart';
import 'dart:math' as math;

class RemiMockup extends StatelessWidget {
  const RemiMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 290,
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 60,
            offset: Offset(0, 30),
          )
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildBubble("Hey, need a receipt for today's sale 🧾", false),
          const SizedBox(height: 8),
          _buildBubble("Sent! ✅", true),
          const SizedBox(height: 8),
          _buildBubble("Generating...", false),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.ivory,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 5, decoration: BoxDecoration(color: AppColors.bg.withOpacity(0.15), borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 5),
                Container(height: 5, width: 60, decoration: BoxDecoration(color: AppColors.bg.withOpacity(0.15), borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 5),
                Container(height: 5, decoration: BoxDecoration(color: AppColors.bg.withOpacity(0.15), borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 6),
                const Text('TOTAL — ₦24,500', style: TextStyle(fontFamily: 'IBM Plex Mono', fontSize: 10, fontWeight: FontWeight.w500, color: AppColors.accentDeep)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBubble(String text, bool isRight) {
    return Align(
      alignment: isRight ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 120),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isRight ? AppColors.surface2 : AppColors.accentDeep,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(8),
            topRight: const Radius.circular(8),
            bottomLeft: Radius.circular(isRight ? 8 : 2),
            bottomRight: Radius.circular(isRight ? 2 : 8),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'IBM Plex Mono',
            fontSize: 9,
            color: isRight ? AppColors.ivory : AppColors.accent,
          ),
        ),
      ),
    );
  }
}

class ChatMockup extends StatelessWidget {
  const ChatMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLine(false, 60),
          const SizedBox(height: 5),
          _buildLine(true, 45),
          const SizedBox(height: 5),
          _buildLine(false, 60),
          const SizedBox(height: 5),
          _buildLine(true, 30),
        ],
      ),
    );
  }

  Widget _buildLine(bool isRight, double widthFactor) {
    return Align(
      alignment: isRight ? Alignment.centerRight : Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: widthFactor / 100,
        child: Container(
          height: 9,
          decoration: BoxDecoration(
            color: isRight ? AppColors.accentDeep : AppColors.surface2,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
      ),
    );
  }
}

class TasksMockup extends StatelessWidget {
  const TasksMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          _buildRow(true, 100),
          const SizedBox(height: 7),
          _buildRow(false, 100),
          const SizedBox(height: 7),
          _buildRow(true, 60),
        ],
      ),
    );
  }

  Widget _buildRow(bool done, double widthFactor) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: done ? AppColors.accent : Colors.transparent,
            border: Border.all(color: AppColors.accent),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: widthFactor / 100,
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.surface2,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class StreamMockup extends StatelessWidget {
  const StreamMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(8),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _buildTile(true),
          _buildTile(false),
          _buildTile(false),
          _buildTile(true),
        ],
      ),
    );
  }

  Widget _buildTile(bool live) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(5),
      ),
      child: live
          ? Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            )
          : null,
    );
  }
}

class QuoteMockup extends StatelessWidget {
  const QuoteMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('"', style: TextStyle(fontFamily: 'Space Grotesk', fontSize: 32, color: AppColors.accentDeep, height: 0.5)),
          const SizedBox(height: 8),
          _buildLine(90),
          const SizedBox(height: 8),
          _buildLine(70),
          const SizedBox(height: 8),
          _buildLine(40),
        ],
      ),
    );
  }

  Widget _buildLine(double widthFactor) {
    return FractionallySizedBox(
      widthFactor: widthFactor / 100,
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    );
  }
}

class PropertyMockup extends StatelessWidget {
  const PropertyMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(9),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.accentDeep),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Text('● Rent paid', style: TextStyle(fontFamily: 'IBM Plex Mono', fontSize: 8, color: AppColors.accent)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface2,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GooeyFabMockup extends StatelessWidget {
  const GooeyFabMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Animate(
            onPlay: (controller) => controller.repeat(),
          ).custom(
            duration: 4.seconds,
            builder: (context, value, child) {
              // Simulate blob morphing with scale and slight rotation
              final scaleX = 1.0 + 0.1 * math.sin(value * math.pi * 2);
              final scaleY = 1.0 + 0.1 * math.cos(value * math.pi * 2);
              return Transform.scale(
                scaleX: scaleX,
                scaleY: scaleY,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withOpacity(0.35),
                        blurRadius: 30,
                      )
                    ],
                  ),
                ),
              );
            },
          ),
          Animate(
            onPlay: (controller) => controller.repeat(),
          ).custom(
            duration: 4.seconds,
            builder: (context, value, child) {
              // Simulate orbiting dot
              final angle = value * math.pi * 2;
              const radius = 35.0;
              final opacity = (math.sin(angle) + 1) / 2; // fade in and out
              return Transform.translate(
                offset: Offset(radius * math.cos(angle), radius * math.sin(angle)),
                child: Opacity(
                  opacity: opacity,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
