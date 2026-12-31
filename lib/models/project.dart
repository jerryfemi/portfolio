import 'external_link.dart';
import 'media.dart';
import 'project_credit.dart';
import 'project_note.dart';

enum ProjectCategory {
  game('Games'),
  saas('Products'),
  app('Apps'),
  package('Open source'),
  tool('Tools');

  const ProjectCategory(this.label);

  /// Name shown on filters and tags.
  final String label;
}

enum ProjectStatus {
  live('Live'),
  inProgress('In progress'),
  sourceOnly('Code on GitHub');

  const ProjectStatus(this.label);
  final String label;
}

/// How prominently a project appears on the home page.
enum ProjectTier {
  /// The big section with its own page (GameVerse, Remi).
  featured,

  /// A row with an image under "More work".
  more,

  /// A short entry under "Also built".
  also,

  /// Not shown anywhere yet, e.g. a project that isn't finished.
  hidden,
}

/// The colours of a featured project's section, taken from the project's own
/// look rather than the site's.
enum ProjectPalette {
  /// GameVerse's obsidian.
  dark,

  /// Remi's paper and blue.
  paper,

  /// Bezel's electric blue and lime.
  blue,

  /// Tutee's pale sky and cobalt.
  sky,
}

class Project {
  const Project({
    required this.slug,
    required this.name,
    required this.tagline,
    required this.summary,
    required this.category,
    required this.status,
    required this.tier,
    required this.stack,
    this.palette = ProjectPalette.dark,
    this.comingSoon,
    this.role,
    this.highlights = const [],
    this.challenges = const [],
    this.cover,
    this.heroMedia,
    this.gallery = const [],
    this.links = const [],
    this.credit,
  });

  /// URL-safe id, used for the project page: `/work/<slug>`.
  final String slug;
  final String name;

  /// One line for cards and lists.
  final String tagline;

  /// A short paragraph for the top of the project page.
  final String summary;
  final ProjectCategory category;
  final ProjectStatus status;
  final ProjectTier tier;
  final List<String> stack;

  /// Only used when [tier] is [ProjectTier.featured].
  final ProjectPalette palette;

  /// Where an unfinished project will be released, e.g. "Coming soon to the
  /// App Store and Google Play". Shown on the home page and the project page.
  final String? comingSoon;

  /// What Jeremiah did on it, when that's worth saying.
  final String? role;

  /// What it does well, shown next to the cover.
  final List<ProjectNote> highlights;

  /// What was hard and how it was solved, shown on the project page.
  final List<ProjectNote> challenges;
  final Media? cover;

  /// A tall clip for the home page hero when this project leads. It already
  /// shows a device, so it isn't put in a phone frame.
  final Media? heroMedia;
  final List<Media> gallery;
  final List<ExternalLink> links;

  /// A small line at the bottom of the project page.
  final ProjectCredit? credit;

  /// Only projects with something to say get their own page.
  bool get hasPage => tier != ProjectTier.hidden && (tier == ProjectTier.featured || challenges.isNotEmpty);

  ExternalLink? linkOf(LinkKind kind) {
    for (final link in links) {
      if (link.kind == kind) return link;
    }
    return null;
  }
}
