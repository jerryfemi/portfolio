import '../models/project.dart';
import '../repositories/portfolio_repository.dart';
import 'observable.dart';

/// Which kind of project the work list is showing. Null means all of them.
class ProjectFilter {
  ProjectFilter(this._repository);

  final PortfolioRepository _repository;

  final selected = Observable<ProjectCategory?>(null);

  /// Categories worth offering as filters.
  List<ProjectCategory> get options => _repository.categoriesInUse;

  /// The projects to show for the current choice.
  List<Project> get visible {
    final category = selected.value;
    return category == null ? _repository.projects : _repository.byCategory(category);
  }

  void select(ProjectCategory? category) => selected.value = category;

  /// Tapping the chosen filter again goes back to showing everything.
  void toggle(ProjectCategory category) => select(selected.value == category ? null : category);

  void dispose() => selected.dispose();
}
