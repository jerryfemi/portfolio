import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../state/portfolio_scope.dart';

/// Placeholder until the UI is built: proves the content is wired up.
class HomePage extends StatelessComponent {
  const HomePage({super.key});

  @override
  Component build(BuildContext context) {
    final repo = PortfolioScope.of(context);
    return main_([
      h1([.text(repo.profile.name)]),
      p([.text(repo.profile.intro)]),
      ul([
        for (final project in repo.projects) li([.text('${project.name}: ${project.tagline}')]),
      ]),
    ]);
  }
}
