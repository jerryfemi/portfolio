import 'credential.dart';
import 'external_link.dart';
import 'media.dart';
import 'project_note.dart';

/// Who the portfolio is about, and how to reach him.
class Profile {
  const Profile({
    required this.name,
    required this.role,
    required this.intro,
    required this.availability,
    required this.email,
    required this.socials,
    required this.skills,
    required this.about,
    required this.credentials,
    this.services = const [],
    this.servicesNote = '',
    this.cv,
    this.photo,
  });

  final String name;
  final String role;

  /// The paragraph under the name in the hero.
  final String intro;

  /// e.g. "Open to Flutter roles". Empty hides it.
  final String availability;
  final ExternalLink email;
  final List<ExternalLink> socials;
  final List<String> skills;

  /// Paragraphs for "How I work".
  final List<String> about;
  final List<Credential> credentials;

  /// What a client can hire him to build, for "What I can build for you".
  final List<ProjectNote> services;

  /// The line under the services, inviting a client to get in touch.
  final String servicesNote;
  final ExternalLink? cv;
  final Media? photo;
}
