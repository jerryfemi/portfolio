import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../models/project.dart';
import 'shared/link_out.dart';

/// A compact grid for the smaller projects.
class AlsoBuilt extends StatelessComponent {
  const AlsoBuilt(this.projects, {super.key});

  final List<Project> projects;

  @override
  Component build(BuildContext context) {
    return section(classes: 'band-soft', [
      div(classes: 'wrap section-pad', [
        h2(classes: 'display section-title', [.text('Also built')]),
        div(classes: 'also-grid', [
          for (final project in projects)
            div(classes: 'also-item', [
              p(classes: 'display also-name', [
                .text(project.name),
                if (project.status == ProjectStatus.inProgress) span(classes: 'badge', [.text('In progress')]),
              ]),
              p(classes: 'also-text', [.text(project.tagline)]),
              for (final link in project.links) LinkOut(link, classes: 'small-link'),
            ]),
        ]),
      ]),
    ]);
  }
}
