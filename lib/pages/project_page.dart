import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../state/portfolio_scope.dart';

/// Placeholder until the UI is built.
class ProjectPage extends StatelessComponent {
  const ProjectPage({required this.slug, super.key});

  final String slug;

  @override
  Component build(BuildContext context) {
    final project = PortfolioScope.of(context).find(slug);
    if (project == null) return main_([h1([.text('Not found')])]);
    return main_([
      h1([.text(project.name)]),
      p([.text(project.summary)]),
      for (final note in project.challenges) ...[
        h2([.text(note.title)]),
        p([.text(note.body)]),
      ],
    ]);
  }
}
