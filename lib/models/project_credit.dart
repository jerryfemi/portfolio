import 'external_link.dart';

/// Thanks for someone else's work used in a project, as its licence asks.
class ProjectCredit {
  const ProjectCredit(this.text, {required this.links});

  final String text;

  /// The original work and its licence.
  final List<ExternalLink> links;
}
