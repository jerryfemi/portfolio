import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../app/breakpoints.dart';
import 'project_mockups.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = deviceOf(context) == DeviceType.mobile;

    return Container(
      constraints: const BoxConstraints(maxWidth: 1080),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20.0 : 48.0,
        vertical: 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SELECTED WORK', style: AppText.monoAccent.copyWith(fontSize: 12, letterSpacing: 1.0)),
          const SizedBox(height: 14),
          Text('Projects', style: AppText.display.copyWith(fontSize: 34)),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              'Shipped projects across mobile, SaaS, and one open-source package. Remi leads because it\'s live, in real hands, solving a real problem.',
              style: AppText.body.copyWith(fontSize: 15),
            ),
          ),
          const SizedBox(height: 48),

          _buildFeaturedRemi(isMobile),
          const SizedBox(height: 20),
          _buildProjectGrid(isMobile),
          const SizedBox(height: 40),
          _buildPackageCard(isMobile),
        ],
      ),
    );
  }

  Widget _buildFeaturedRemi(bool isMobile) {
    final visual = Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF14332B), AppColors.bg],
          stops: [0.0, 0.7],
        ),
      ),
      padding: const EdgeInsets.all(48),
      alignment: Alignment.center,
      child: const RemiMockup(),
    );

    final content = Padding(
      padding: const EdgeInsets.all(48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Badge('Featured', isAccent: true),
              _Badge('SaaS', isAccent: false),
              _Badge('WhatsApp Bot', isAccent: false),
            ],
          ),
          const SizedBox(height: 18),
          Text('Remi', style: AppText.display.copyWith(fontSize: 28)),
          const SizedBox(height: 12),
          Text(
            'A WhatsApp-automated bot that generates receipts for business owners on the spot — no app to download, no dashboard to learn. Message it, get a receipt.',
            style: AppText.body.copyWith(fontSize: 15, height: 1.65),
          ),
          const SizedBox(height: 24),
          const Wrap(
            spacing: 20,
            runSpacing: 10,
            children: [
              _Link('Live demo ↗'),
              _Link('Case study ↗'),
            ],
          ),
        ],
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: isMobile
          ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [visual, content])
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: visual),
                  Expanded(child: content),
                ],
              ),
            ),
    );
  }

  Widget _buildProjectGrid(bool isMobile) {
    const cards = [
      _ProjectCard(
        title: 'Social',
        description: 'A chat app — real-time messaging built with the same attention to feel as the apps people already use daily.',
        category: 'Mobile',
        tags: ['Flutter', 'Realtime'],
        gradientColors: [Color(0xFF14332B), AppColors.bg],
        mockup: ChatMockup(),
      ),
      _ProjectCard(
        title: 'Buddy',
        description: 'A three-in-one productivity app — tasks, notes, and events/reminders in one place instead of three separate apps.',
        category: 'Mobile',
        tags: ['Flutter', 'Local storage'],
        gradientColors: [Color(0xFF173B32), AppColors.surface],
        mockup: TasksMockup(),
      ),
      _ProjectCard(
        title: 'StreamVault',
        description: 'A streaming IPTV app for Sports and Movies, pulling from the iptv-org public catalogue with live EPG guide data.',
        category: 'Mobile',
        tags: ['Flutter', 'media_kit', 'Riverpod'],
        gradientColors: [AppColors.bg, Color(0xFF173B32)],
        mockup: StreamMockup(),
      ),
      _ProjectCard(
        title: 'Quotesy',
        description: 'A quotes app — daily inspiration, save and share your favorites, clean and distraction-free.',
        category: 'Mobile',
        tags: ['Flutter'],
        gradientColors: [AppColors.surface, Color(0xFF1F6F5C)],
        mockup: QuoteMockup(),
      ),
    ];

    if (isMobile) {
      return Column(
        children: cards.map((c) => Padding(padding: const EdgeInsets.only(bottom: 20), child: c)).toList()
          ..add(_buildPropertyCard(isMobile)),
      );
    }

    return Column(
      children: [
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: cards[0]),
            SizedBox(width: 20),
            Expanded(child: cards[1]),
          ],
        ),
        const SizedBox(height: 20),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: cards[2]),
            SizedBox(width: 20),
            Expanded(child: cards[3]),
          ],
        ),
        const SizedBox(height: 20),
        _buildPropertyCard(isMobile),
      ],
    );
  }

  Widget _buildPropertyCard(bool isMobile) {
    final visual = Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF14332B), AppColors.bg],
        ),
      ),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(20),
      child: const PropertyMockup(),
    );

    final content = Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Badge('Mobile + Web', isAccent: false),
          const SizedBox(height: 12),
          Text('Property management app', style: AppText.displayMedium.copyWith(fontSize: 18)),
          const SizedBox(height: 8),
          Text(
            'Landlords list houses, assign tasks to staff, and track rent status. Tenants get a dashboard for their rent status and can file maintenance complaints directly. A marketplace layer lets house finders discover listings — plus a separate web admin panel.',
            style: AppText.body.copyWith(fontSize: 13.5, height: 1.55),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: const ['Flutter', 'Flutter Web (admin)', 'Marketplace'].map((t) => _MiniTag(t)).toList(),
          ),
        ],
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      child: isMobile
          ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [visual, content])
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(width: 280, child: visual),
                  Expanded(child: content),
                ],
              ),
            ),
    );
  }

  Widget _buildPackageCard(bool isMobile) {
    final visual = Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.bg, Color(0xFF14332B)],
        ),
      ),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(20),
      child: const GooeyFabMockup(),
    );

    final content = Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Badge('Flutter package', isAccent: false),
          const SizedBox(height: 12),
          Text('Gooey FAB', style: AppText.displayMedium.copyWith(fontSize: 18)),
          const SizedBox(height: 8),
          Text(
            'A floating action button with a meatball-shader-style gooey blob effect — the little detail that makes an app feel considered instead of default Material.',
            style: AppText.body.copyWith(fontSize: 13.5, height: 1.55),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: const ['pub.dev', 'CustomPainter'].map((t) => _MiniTag(t)).toList(),
          ),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('OPEN SOURCE', style: AppText.monoAccent.copyWith(fontSize: 12, letterSpacing: 1.0)),
        const SizedBox(height: 14),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(14),
          ),
          clipBehavior: Clip.antiAlias,
          child: isMobile
              ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [visual, content])
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(width: 220, child: visual),
                      Expanded(child: content),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String category;
  final List<String> tags;
  final List<Color> gradientColors;
  final Widget mockup;

  const _ProjectCard({
    required this.title,
    required this.description,
    required this.category,
    required this.tags,
    required this.gradientColors,
    required this.mockup,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 160,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: gradientColors,
              ),
            ),
            alignment: Alignment.center,
            child: mockup,
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Badge(category, isAccent: false),
                const SizedBox(height: 12),
                Text(title, style: AppText.displayMedium.copyWith(fontSize: 18)),
                const SizedBox(height: 8),
                Text(description, style: AppText.body.copyWith(fontSize: 13.5, height: 1.55)),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: tags.map((t) => _MiniTag(t)).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final bool isAccent;

  const _Badge(this.text, {required this.isAccent});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isAccent ? AppColors.accent.withOpacity(0.06) : Colors.transparent,
        border: Border.all(color: isAccent ? AppColors.accentDeep : AppColors.border),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'IBM Plex Mono',
          fontSize: 11,
          color: isAccent ? AppColors.accent : AppColors.muted,
        ),
      ),
    );
  }
}

class _Link extends StatelessWidget {
  final String text;
  const _Link(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.accent)),
      ),
      padding: const EdgeInsets.only(bottom: 2),
      child: Text(
        text,
        style: const TextStyle(fontFamily: 'IBM Plex Mono', fontSize: 12, color: AppColors.ivory),
      ),
    );
  }
}

class _MiniTag extends StatelessWidget {
  final String text;
  const _MiniTag(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        text,
        style: const TextStyle(fontFamily: 'IBM Plex Mono', fontSize: 10, color: AppColors.muted),
      ),
    );
  }
}
