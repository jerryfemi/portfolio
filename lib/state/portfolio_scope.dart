import 'package:jaspr/jaspr.dart';

import '../repositories/portfolio_repository.dart';

/// Makes the content available to every component below it:
/// `PortfolioScope.of(context).profile`.
class PortfolioScope extends InheritedComponent {
  const PortfolioScope({required this.repository, required super.child, super.key});

  final PortfolioRepository repository;

  static PortfolioRepository of(BuildContext context) {
    final scope = context.dependOnInheritedComponentOfExactType<PortfolioScope>();
    assert(scope != null, 'No PortfolioScope above this component.');
    return scope!.repository;
  }

  @override
  bool updateShouldNotify(PortfolioScope oldComponent) => repository != oldComponent.repository;
}
