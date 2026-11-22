import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../state/portfolio_scope.dart';
import 'shared/link_out.dart';

/// The closing call to action and the footer links.
class ContactSection extends StatelessComponent {
  const ContactSection({super.key});

  @override
  Component build(BuildContext context) {
    final profile = PortfolioScope.of(context).profile;
    return footer(id: 'contact', classes: 'band-dark', [
      div(classes: 'wrap contact', [
        h2(classes: 'display contact-title', [.text('Hiring a Flutter developer?')]),
        div(classes: 'actions', [
          LinkOut(profile.email, classes: 'pill pill-solid pill-large', label: 'Email me'),
          span(classes: 'contact-address', [.text(profile.email.label)]),
        ]),
        div(classes: 'contact-links', [
          for (final link in profile.socials) LinkOut(link),
          if (profile.cv case final cv?) LinkOut(cv),
        ]),
      ]),
    ]);
  }
}
