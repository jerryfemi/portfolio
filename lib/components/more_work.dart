import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../models/project.dart';
import '../routing/app_routes.dart';
import 'shared/media_view.dart';

/// Image-and-text rows for the second tier of projects.
class MoreWork extends StatelessComponent {
  const MoreWork(this.projects, {super.key});

  final List<Project> projects;

  @override
  Component build(BuildContext context) {
    return section(classes: 'wrap section-pad', [
      h2(classes: 'display section-title', [.text('More work')]),
      div(classes: 'work-rows', [for (final project in projects) _row(project)]),
    ]);
  }

  Component _row(Project project) {
    final target = project.hasPage ? AppRoutes.projectOf(project) : (project.links.firstOrNull?.url ?? '#');
    final leaves = target.startsWith('http');
    return a(
      href: target,
      classes: 'work-row',
      attributes: leaves ? const {'target': '_blank', 'rel': 'noopener'} : null,
      [
        div(classes: 'work-media', [
          if (project.cover case final cover?)
            MediaView(cover, classes: 'fill')
          else
            span(classes: 'work-media-empty', [.text(project.name)]),
        ]),
        div([
          p(classes: 'display work-name', [.text(project.name)]),
          p(classes: 'work-text', [.text(project.tagline)]),
          p(classes: 'work-stack', [.text(project.stack.join(', '))]),
        ]),
      ],
    );
  }
}
