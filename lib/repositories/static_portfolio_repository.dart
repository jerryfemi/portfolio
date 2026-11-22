import '../data/profile_content.dart';
import '../data/project_content.dart';
import '../models/profile.dart';
import '../models/project.dart';
import 'portfolio_repository.dart';

/// Serves the content written in `lib/data/`.
class StaticPortfolioRepository implements PortfolioRepository {
  StaticPortfolioRepository({Profile? profile, List<Project>? projects})
      : profile = profile ?? profileContent,
        _all = List.unmodifiable(projects ?? projectContent) {
    _checkSlugs();
  }

  @override
  final Profile profile;

  /// Everything, hidden projects included. The pages only see [projects].
  final List<Project> _all;

  @override
  late final List<Project> projects = List.unmodifiable(_all.where((p) => p.tier != ProjectTier.hidden));

  late final Map<String, Project> _bySlug = {for (final p in projects) p.slug: p};

  @override
  List<Project> byTier(ProjectTier tier) => projects.where((p) => p.tier == tier).toList();

  @override
  List<Project> byCategory(ProjectCategory category) => projects.where((p) => p.category == category).toList();

  @override
  Project? find(String slug) => _bySlug[slug];

  @override
  List<Project> get projectsWithPages => projects.where((p) => p.hasPage).toList();

  @override
  List<ProjectCategory> get categoriesInUse =>
      ProjectCategory.values.where((c) => projects.any((p) => p.category == c)).toList();

  /// Two projects with one slug would share a URL; fail early instead.
  void _checkSlugs() {
    final seen = <String>{};
    for (final p in _all) {
      if (!seen.add(p.slug)) throw StateError('Two projects use the slug "${p.slug}".');
      if (!RegExp(r'^[a-z0-9]+(-[a-z0-9]+)*$').hasMatch(p.slug)) {
        throw StateError('"${p.slug}" is not a valid slug: use lowercase letters, numbers and dashes.');
      }
    }
  }
}
