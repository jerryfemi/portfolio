import '../models/profile.dart';
import '../models/project.dart';

/// Where the pages get their content. Pages depend on this, not on the
/// content files, so the content could later come from a CMS or JSON
/// without touching any page.
abstract interface class PortfolioRepository {
  Profile get profile;

  /// Every project, in display order.
  List<Project> get projects;

  List<Project> byTier(ProjectTier tier);

  List<Project> byCategory(ProjectCategory category);

  /// The project with this slug, or null.
  Project? find(String slug);

  /// Projects that get their own page, used to build the routes.
  List<Project> get projectsWithPages;

  /// Categories that have at least one project, in enum order.
  List<ProjectCategory> get categoriesInUse;
}
