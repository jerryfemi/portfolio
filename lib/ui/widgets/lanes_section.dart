import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../app/breakpoints.dart';

class LanesSection extends StatelessWidget {
  const LanesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final device = deviceOf(context);
    final isMobile = device == DeviceType.mobile;

    return Container(
      constraints: const BoxConstraints(maxWidth: 1080),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20.0 : 48.0,
        vertical: 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'WHAT I DO',
            style: AppText.monoAccent.copyWith(
              fontSize: 12,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Three lanes, one way of thinking.',
            style: AppText.display.copyWith(fontSize: 34),
          ),
          const SizedBox(height: 48),
          _buildLanesGrid(isMobile),
        ],
      ),
    );
  }

  Widget _buildLanesGrid(bool isMobile) {
    const lanes = [
      _LaneData(
        number: '01 / Mobile',
        title: 'Cross-platform apps',
        description:
            'Flutter apps built end to end — architecture, state, and the '
            'unglamorous parts like EPG parsing and header spoofing that make '
            'an app actually work in the real world.',
      ),
      _LaneData(
        number: '02 / SaaS',
        title: 'Full-stack products',
        description:
            'Remi automates receipts over WhatsApp for real business owners — '
            'the kind of product that has to work correctly the first time, '
            'every time.',
      ),
      _LaneData(
        number: '03 / Design',
        title: 'Graphic design',
        description:
            'Brand and visual work alongside the code — the same eye for '
            'detail applied before a single widget gets built.',
      ),
    ];

    if (isMobile) {
      return Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: lanes.map((lane) {
            final isLast = lane == lanes.last;
            return _LaneCard(lane: lane, showBottomBorder: !isLast);
          }).toList(),
        ),
      );
    }

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: lanes.map((lane) {
            final isLast = lane == lanes.last;
            return Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: isLast
                      ? null
                      : const Border(
                          right: BorderSide(color: AppColors.border),
                        ),
                ),
                padding: const EdgeInsets.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lane.number,
                      style: AppText.monoAccent.copyWith(fontSize: 12),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      lane.title,
                      style: AppText.displayMedium.copyWith(fontSize: 19),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      lane.description,
                      style: AppText.body.copyWith(fontSize: 14),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _LaneData {
  final String number;
  final String title;
  final String description;

  const _LaneData({
    required this.number,
    required this.title,
    required this.description,
  });
}

class _LaneCard extends StatelessWidget {
  final _LaneData lane;
  final bool showBottomBorder;

  const _LaneCard({required this.lane, required this.showBottomBorder});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: showBottomBorder
            ? const Border(bottom: BorderSide(color: AppColors.border))
            : null,
      ),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lane.number,
            style: AppText.monoAccent.copyWith(fontSize: 12),
          ),
          const SizedBox(height: 18),
          Text(
            lane.title,
            style: AppText.displayMedium.copyWith(fontSize: 19),
          ),
          const SizedBox(height: 10),
          Text(
            lane.description,
            style: AppText.body.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
