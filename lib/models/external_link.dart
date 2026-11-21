/// What a link points to. The UI picks wording and icons from this, so the
/// content files only say where a link goes, not how it looks.
enum LinkKind { live, github, caseStudy, download, certificate, email, social }

/// A link to somewhere outside the portfolio.
class ExternalLink {
  const ExternalLink({required this.label, required this.url, required this.kind});

  /// Builds a `mailto:` link for [address].
  const ExternalLink.email(String address)
      : label = address,
        url = 'mailto:$address',
        kind = LinkKind.email;

  final String label;
  final String url;
  final LinkKind kind;

  /// True for links that leave the site, so the UI can open them in a new tab.
  bool get isExternal => url.startsWith('http');
}
