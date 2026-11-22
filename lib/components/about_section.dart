import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../state/portfolio_scope.dart';
import 'shared/link_out.dart';

class AboutSection extends StatelessComponent {
  const AboutSection({super.key});

  @override
  Component build(BuildContext context) {
    final profile = PortfolioScope.of(context).profile;
    return section(id: 'about', classes: 'wrap section-pad about', [
      h2(classes: 'display section-title', [.text('How I work')]),
      div(classes: 'about-body', [
        for (final paragraph in profile.about) p([.text(paragraph)]),
        ul(classes: 'skills', [for (final skill in profile.skills) li([.text(skill)])]),
        for (final credential in profile.credentials)
          div(classes: 'credential', [
            span([
              strong([.text(credential.title)]),
              br(),
              span(classes: 'muted', [.text('${credential.issuer}, ${credential.detail}')]),
            ]),
            if (credential.link case final link?) LinkOut(link, classes: 'small-link', label: 'View certificate'),
          ]),
      ]),
    ]);
  }
}
