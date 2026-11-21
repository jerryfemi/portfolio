import '../models/project.dart';

/// Every URL on the site in one place, so links and routes can't drift apart.
abstract final class AppRoutes {
  static const home = '/';

  /// Home-page sections, for the nav bar.
  static const work = '/#work';
  static const about = '/#about';
  static const contact = '/#contact';

  static String project(String slug) => '/work/$slug';

  static String projectOf(Project project) => AppRoutes.project(project.slug);
}

/// Browser tab titles.
abstract final class PageTitles {
  static const site = 'Jeremiah Kehinde, Flutter developer';

  static String project(Project project) => '${project.name}, by Jeremiah Kehinde';
}
