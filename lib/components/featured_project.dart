import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../models/project.dart';
import '../routing/app_routes.dart';
import 'shared/media_view.dart';

/// The dark full-width section for the lead project.
class FeaturedProject extends StatelessComponent {
  const FeaturedProject(this.project, {super.key});

  final Project project;

  @override
  Component build(BuildContext context) {
    return section(id: 'work', classes: 'band-dark', [
      div(classes: 'wrap section-pad', [
        h2(classes: 'display featured-title', [.text(project.name)]),
        p(classes: 'featured-summary', [.text(project.summary)]),
        div(classes: 'featured-grid', [
          if (project.cover case final cover?) div(classes: 'featured-media', [MediaView(cover, classes: 'fill')]),
          div(classes: 'featured-notes', [
            for (final note in project.highlights)
              div([
                p(classes: 'display note-title', [.text(note.title)]),
                p(classes: 'note-body', [.text(note.body)]),
              ]),
            if (project.hasPage)
              a(href: AppRoutes.projectOf(project), classes: 'text-link', [.text('Read how I built it')]),
          ]),
        ]),
      ]),
    ]);
  }
}
