import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../routing/app_routes.dart';
import '../state/portfolio_scope.dart';
import 'shared/link_out.dart';

class SiteHeader extends StatelessComponent {
  const SiteHeader({super.key});

  @override
  Component build(BuildContext context) {
    final profile = PortfolioScope.of(context).profile;
    return header(classes: 'wrap site-header', [
      a(href: AppRoutes.home, classes: 'brand display', [.text(profile.name)]),
      nav(classes: 'site-nav', [
        a(href: AppRoutes.work, classes: 'nav-link', [.text('Work')]),
        a(href: AppRoutes.about, classes: 'nav-link', [.text('About')]),
        a(href: AppRoutes.contact, classes: 'nav-link', [.text('Contact')]),
        if (profile.cv case final cv?) LinkOut(cv, classes: 'pill pill-outline', label: 'Download CV'),
      ]),
    ]);
  }
}
