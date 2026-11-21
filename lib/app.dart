import 'package:jaspr/jaspr.dart';

import 'repositories/static_portfolio_repository.dart';
import 'routing/router.dart';
import 'state/portfolio_scope.dart';

/// The whole site: content at the top, routes below it.
///
/// A `@client` component can only take values that survive being sent to the
/// browser, so the repository is created here rather than passed in.
@client
class App extends StatelessComponent {
  const App({super.key});

  static final repository = StaticPortfolioRepository();

  @override
  Component build(BuildContext context) {
    return PortfolioScope(repository: repository, child: buildRouter(repository));
  }
}
