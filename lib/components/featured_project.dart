import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../models/external_link.dart';
import '../models/project.dart';
import '../routing/app_routes.dart';
import 'shared/link_out.dart';
import 'shared/media_view.dart';

/// A full-width section for a featured project, in that project's colours.
class FeaturedProject extends StatelessComponent {
  const FeaturedProject(this.project, {this.anchor, super.key});

  final Project project;

  /// Page anchor, so the first featured section can be the "Work" link target.
  final String? anchor;

  @override
  Component build(BuildContext context) {
    final live = project.linkOf(LinkKind.live);
    final band = switch (project.palette) {
      ProjectPalette.dark => 'band-dark',
      ProjectPalette.paper => 'band-paper',
      ProjectPalette.blue => 'band-blue',
      ProjectPalette.sky => 'band-sky',
    };
    return section(id: anchor, classes: 'featured $band', [
      div(classes: 'wrap section-pad', [
        h2(classes: 'display featured-title', [.text(project.name)]),
        p(classes: 'featured-tagline', [.text(project.tagline)]),
        if (project.comingSoon case final note?) p(classes: 'coming-soon', [.text(note)]),
        p(classes: 'featured-summary', [.text(project.summary)]),
        div(classes: 'featured-grid', [
          if (project.cover case final cover?) div(classes: 'featured-media', [MediaView(cover, classes: 'fill')]),
          div(classes: 'featured-notes', [
            for (final note in project.highlights)
              div([
                p(classes: 'display note-title', [.text(note.title)]),
                p(classes: 'note-body', [.text(note.body)]),
              ]),
            div(classes: 'featured-links', [
              if (project.hasPage)
                a(href: AppRoutes.projectOf(project), classes: 'text-link', [.text('Read how I built it')]),
              if (live != null) LinkOut(live, classes: 'text-link'),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
