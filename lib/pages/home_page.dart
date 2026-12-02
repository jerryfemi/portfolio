import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/about_section.dart';
import '../components/also_built.dart';
import '../components/contact_section.dart';
import '../components/featured_project.dart';
import '../components/hero_section.dart';
import '../components/more_work.dart';
import '../components/services_section.dart';
import '../components/site_header.dart';
import '../models/project.dart';
import '../state/portfolio_scope.dart';

class HomePage extends StatelessComponent {
  const HomePage({super.key});

  @override
  Component build(BuildContext context) {
    final repo = PortfolioScope.of(context);
    return div(classes: 'page', [
      const SiteHeader(),
      main_([
        const HeroSection(),
        for (final (i, project) in repo.byTier(ProjectTier.featured).indexed)
          FeaturedProject(project, anchor: i == 0 ? 'work' : null),
        MoreWork(repo.byTier(ProjectTier.more)),
        AlsoBuilt(repo.byTier(ProjectTier.also)),
        const ServicesSection(),
        const AboutSection(),
      ]),
      const ContactSection(),
    ]);
  }
}
