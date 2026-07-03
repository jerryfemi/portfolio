import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme.dart';
import '../../app/breakpoints.dart';
import 'frame_corner.dart';
import 'dart:math' as math;

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = deviceOf(context) == DeviceType.mobile;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20.0 : 48.0,
        vertical: isMobile ? 80.0 : 120.0,
      ),
      constraints: const BoxConstraints(maxWidth: 1080),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Frame Corners (Hide on mobile)
          if (!isMobile)
            const Positioned(top: 20, left: 20, child: FrameCorner()),
          if (!isMobile)
            const Positioned(
              top: 20,
              right: 20,
              child: FrameCorner(angle: math.pi / 2),
            ),
          if (!isMobile)
            const Positioned(
              bottom: 120,
              left: 20,
              child: FrameCorner(angle: -math.pi / 2),
            ),
          if (!isMobile)
            const Positioned(
              bottom: 120,
              right: 20,
              child: FrameCorner(angle: math.pi),
            ),

          // Content
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildEyebrow(),
              const SizedBox(height: 32),
              _buildTitle(isMobile),
              const SizedBox(height: 28),
              _buildSubText(isMobile),
              const SizedBox(height: 40),
              _buildActions(isMobile),
              const SizedBox(height: 64),
              const _GuideStrip(),
              const SizedBox(height: 48),
              Text(
                'SCROLL ↓',
                style: AppText.mono.copyWith(fontSize: 11, letterSpacing: 1.5),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEyebrow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.06),
        border: Border.all(color: AppColors.accentDeep),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Animate(onPlay: (controller) => controller.repeat()).custom(
            duration: 2.seconds,
            builder: (context, value, child) {
              final opacity =
                  0.3 + (0.7 * (math.sin(value * math.pi * 2) + 1) / 2);
              return Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: opacity),
                  shape: BoxShape.circle,
                ),
              );
            },
          ),
          const SizedBox(width: 8),
          Text(
            'PRODUCT ENGINEER — AVAILABLE FOR WORK',
            style: AppText.monoAccent.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle(bool isMobile) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: AppText.display.copyWith(fontSize: isMobile ? 40 : 60),
        children: const [
          TextSpan(text: 'I build software\npeople '),
          TextSpan(
            text: 'actually use.',
            style: TextStyle(color: AppColors.accent),
          ),
        ],
      ),
    );
  }

  Widget _buildSubText(bool isMobile) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 600),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: AppText.body.copyWith(fontSize: isMobile ? 15 : 17),
          children: [
            const TextSpan(text: "I'm a Product Engineer specializing in "),
            TextSpan(
              text: 'Mobile, AI, Web & Full-Stack systems',
              style: AppText.bodyStrong,
            ),
            const TextSpan(
              text:
                  ". I take the ambitious idea in your head and turn it into something real — an app on someone's home screen, opened every day. From a blank repo to the App Store, end to end.",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActions(bool isMobile) {
    final actions = [
      ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.ivory,
          foregroundColor: AppColors.bg,
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: AppText.displayMedium.copyWith(fontSize: 15),
        ),
        child: const Text('Work with me →'),
      ),
      OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.border),
          foregroundColor: AppColors.ivory,
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: AppText.displayMedium.copyWith(fontSize: 15),
        ),
        child: const Text('View projects'),
      ),
      TextButton.icon(
        onPressed: () {},
        style: TextButton.styleFrom(
          foregroundColor: AppColors.muted,
          textStyle: AppText.mono.copyWith(fontSize: 13),
        ),
        icon: const Icon(Icons.download, size: 16),
        label: const Text('Resume'),
      ),
    ];

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          actions[0],
          const SizedBox(height: 14),
          actions[1],
          const SizedBox(height: 14),
          actions[2],
        ],
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        actions[0],
        const SizedBox(width: 14),
        actions[1],
        const SizedBox(width: 14),
        actions[2],
      ],
    );
  }
}

class _GuideStrip extends StatelessWidget {
  const _GuideStrip();

  @override
  Widget build(BuildContext context) {
    final tags = [
      ('●', 'Shipping: Remi'),
      ('01', '8 projects'),
      ('02', 'Full Stack'),
      ('03', 'Mobile Apps'),
      ('04', 'Production'),
      ('05', 'App Store'),
      ('06', 'Play Store'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: tags.map((tag) {
            final isLast = tag == tags.last;
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                border: isLast
                    ? null
                    : const Border(right: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  Text(
                    tag.$1,
                    style: AppText.monoAccent.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(tag.$2, style: AppText.mono.copyWith(fontSize: 12)),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
