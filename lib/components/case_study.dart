import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../models/project.dart';
import '../routing/app_routes.dart';
import 'shared/link_out.dart';
import 'shared/media_view.dart';

/// The body of a project page: summary, facts, pictures, and what was hard.
class CaseStudy extends StatelessComponent {
  const CaseStudy(this.project, {this.next, super.key});

  final Project project;

  /// The project to suggest at the bottom.
  final Project? next;

  @override
  Component build(BuildContext context) {
    return article(classes: 'wrap case', [
      p(classes: 'crumb', [a(href: AppRoutes.work, [.text('Work')]), .text(' / ${project.name}')]),
      h1(classes: 'display case-title', [.text(project.name)]),
      if (project.comingSoon case final note?) p(classes: 'coming-soon', [.text(note)]),
      p(classes: 'case-summary', [.text(project.summary)]),
      dl(classes: 'facts', [
        if (project.role case final role?) _fact('Role', [.text(role)]),
        _fact('Built with', [.text(project.stack.join(', '))]),
        _fact('Status', [.text(project.status.label)]),
        if (project.links.any((l) => l.isExternal))
          _fact('Links', [
            for (final link in project.links.where((l) => l.isExternal)) LinkOut(link, classes: 'text-link'),
          ]),
      ]),
      if (project.cover case final cover?) div(classes: 'case-cover', [MediaView(cover, classes: 'fill', eager: true)]),
      if (project.gallery.isNotEmpty)
        div(classes: 'case-gallery', [for (final shot in project.gallery) div(classes: 'shot', [MediaView(shot, classes: 'fill')])]),
      if (project.highlights.isNotEmpty) _notes('What it does', project),
      if (project.challenges.isNotEmpty) _notes('What was hard', project, challenges: true),
      if (project.credit case final credit?)
        p(classes: 'credit', [
          .text(credit.text),
          for (final (i, link) in credit.links.indexed) ...[.text(i == 0 ? ' ' : ' · '), LinkOut(link)],
        ]),
      if (next case final next?)
        a(href: AppRoutes.projectOf(next), classes: 'next', [
          span(classes: 'muted', [.text('Next project')]),
          span(classes: 'display next-name', [.text(next.name)]),
        ]),
    ]);
  }

  Component _fact(String label, List<Component> value) => div([dt([.text(label)]), dd(value)]);

  Component _notes(String heading, Project project, {bool challenges = false}) {
    final notes = challenges ? project.challenges : project.highlights;
    return section(classes: 'notes', [
      h2(classes: 'display notes-heading', [.text(heading)]),
      div([
        for (final note in notes) ...[
          h3(classes: 'note-heading', [.text(note.title)]),
          p(classes: 'note-text', [.text(note.body)]),
        ],
      ]),
    ]);
  }
}
