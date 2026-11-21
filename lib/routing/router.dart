import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../pages/home_page.dart';
import '../pages/project_page.dart';
import '../repositories/portfolio_repository.dart';
import 'app_routes.dart';

/// One route per project page, listed out rather than matched with a
/// `:slug` pattern, so a static build writes an HTML file for each.
List<RouteBase> buildRoutes(PortfolioRepository repository) => [
      Route(path: AppRoutes.home, title: PageTitles.site, builder: (context, state) => const HomePage()),
      for (final project in repository.projectsWithPages)
        Route(
          path: AppRoutes.projectOf(project),
          title: PageTitles.project(project),
          builder: (context, state) => ProjectPage(slug: project.slug),
        ),
    ];

Component buildRouter(PortfolioRepository repository) => Router(routes: buildRoutes(repository));
