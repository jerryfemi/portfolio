import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../models/external_link.dart';

/// An [ExternalLink] as an anchor. Links that leave the site open in a new tab.
class LinkOut extends StatelessComponent {
  const LinkOut(this.link, {this.classes, this.label, super.key});

  final ExternalLink link;
  final String? classes;

  /// Overrides the link's own label, e.g. "GitHub" in a compact list.
  final String? label;

  @override
  Component build(BuildContext context) {
    return a(
      href: link.url,
      classes: classes,
      attributes: link.isExternal ? const {'target': '_blank', 'rel': 'noopener'} : null,
      [.text(label ?? link.label)],
    );
  }
}
