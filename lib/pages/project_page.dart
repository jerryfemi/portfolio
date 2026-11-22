import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/case_study.dart';
import '../components/contact_section.dart';
import '../components/site_header.dart';
import '../state/portfolio_scope.dart';

class ProjectPage extends StatelessComponent {
  const ProjectPage({required this.slug, super.key});

  final String slug;

  @override
  Component build(BuildContext context) {
    final repo = PortfolioScope.of(context);
    final project = repo.find(slug);
    final withPages = repo.projectsWithPages;
    final index = project == null ? -1 : withPages.indexOf(project);
    final next = withPages.length > 1 && index >= 0 ? withPages[(index + 1) % withPages.length] : null;

    return div(classes: 'page', [
      const SiteHeader(),
      main_([
        if (project == null)
          div(classes: 'wrap section-pad', [h1(classes: 'display', [.text('Project not found')])])
        else
          CaseStudy(project, next: next),
      ]),
      const ContactSection(),
    ]);
  }
}
