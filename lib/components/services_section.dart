import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../state/portfolio_scope.dart';
import 'shared/link_out.dart';

/// What a client can hire Jeremiah to build, and how to start.
class ServicesSection extends StatelessComponent {
  const ServicesSection({super.key});

  @override
  Component build(BuildContext context) {
    final profile = PortfolioScope.of(context).profile;
    return section(id: 'services', classes: 'wrap section-pad services', [
      h2(classes: 'display section-title', [.text('What I can build for you')]),
      div(classes: 'note-row', [
        for (final service in profile.services)
          div([
            h3(classes: 'display row-title', [.text(service.title)]),
            p(classes: 'row-body', [.text(service.body)]),
          ]),
      ]),
      if (profile.servicesNote.isNotEmpty)
        p(classes: 'services-note', [
          .text('${profile.servicesNote} '),
          LinkOut(profile.email, classes: 'text-link', label: profile.email.label),
        ]),
    ]);
  }
}
