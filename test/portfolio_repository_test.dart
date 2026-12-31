import 'package:portfolio/models/external_link.dart';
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

  test('the featured projects are in the right order', () {
    expect(repo.byTier(ProjectTier.featured).map((p) => p.slug), ['bezel', 'remi', 'gameverse', 'tutee']);
  });

  test('Tutee says it is coming soon and has no live link', () {
    final tutee = repo.find('tutee');
    expect(tutee?.comingSoon, isNotNull);
    expect(tutee?.linkOf(LinkKind.live), isNull);
  });

  test('Tutee credits the artist of its character, as the licence asks', () {
    final credit = repo.find('tutee')?.credit;
    expect(credit?.text, contains('ElmerVergara'));
    expect(credit?.links, hasLength(2));
  });

  test('hidden projects are left out everywhere', () {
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
