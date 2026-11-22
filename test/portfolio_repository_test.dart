import 'package:portfolio/models/project.dart';
import 'package:portfolio/repositories/static_portfolio_repository.dart';
import 'package:portfolio/state/project_filter.dart';
import 'package:test/test.dart';

void main() {
  final repo = StaticPortfolioRepository();

  test('every slug is unique and GameVerse has a page', () {
    expect(repo.projects.map((p) => p.slug).toSet().length, repo.projects.length);
    expect(repo.find('gameverse')?.hasPage, isTrue);
  });

  test('GameVerse and Remi are featured, in that order', () {
    expect(repo.byTier(ProjectTier.featured).map((p) => p.slug), ['gameverse', 'remi']);
  });

  test('hidden projects are left out everywhere', () {
    expect(repo.find('bezel'), isNull);
    expect(repo.projects.any((p) => p.tier == ProjectTier.hidden), isFalse);
  });

  test('the filter narrows by category and toggles back to all', () {
    final filter = ProjectFilter(repo);
    filter.toggle(ProjectCategory.app);
    expect(filter.visible.every((p) => p.category == ProjectCategory.app), isTrue);
    filter.toggle(ProjectCategory.app);
    expect(filter.visible.length, repo.projects.length);
  });

  test('a duplicate slug is refused', () {
    final p = repo.projects.first;
    expect(() => StaticPortfolioRepository(projects: [p, p]), throwsStateError);
  });
}
