import 'external_link.dart';

/// A course or certificate, e.g. the Udemy Flutter bootcamp.
class Credential {
  const Credential({required this.title, required this.issuer, required this.detail, this.link});

  final String title;
  final String issuer;
  final String detail;
  final ExternalLink? link;
}
