import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../app/breakpoints.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final device = deviceOf(context);
    final isMobile = device == DeviceType.mobile;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20.0 : 48.0,
        vertical: isMobile ? 20.0 : 28.0,
      ),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'FLUTTERGUY',
            style: TextStyle(
              fontFamily: 'Space Grotesk',
              fontWeight: FontWeight.w700,
              fontSize: 15,
              letterSpacing: 0.02,
              color: AppColors.ivory,
            ),
          ),
          if (!isMobile)
            const Row(
              children: [
                _NavLink('Home', isActive: true),
                SizedBox(width: 32),
                _NavLink('Work'),
                SizedBox(width: 32),
                _NavLink('Design'),
                SizedBox(width: 32),
                _NavLink('Journey'),
                SizedBox(width: 32),
                _NavLink('Contact'),
              ],
            ),
          if (!isMobile)
            Row(
              children: [
                Text(
                  'Search /',
                  style: AppText.mono,
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.bg,
                    textStyle: AppText.monoAccent.copyWith(
                      color: AppColors.bg,
                      fontWeight: FontWeight.w500,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: const Text('Work with me →'),
                ),
              ],
            ),
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.menu, color: AppColors.ivory),
              onPressed: () {},
            ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String title;
  final bool isActive;

  const _NavLink(this.title, {this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        color: isActive ? AppColors.ivory : AppColors.muted,
      ),
    );
  }
}
