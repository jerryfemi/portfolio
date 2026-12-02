import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../models/media.dart';

/// Shows an image, or a silent looping video with its poster.
class MediaView extends StatelessComponent {
  const MediaView(this.media, {this.classes, this.eager = false, super.key});

  final Media media;
  final String? classes;

  /// Load straight away instead of when scrolled near; use for the hero only.
  final bool eager;

  @override
  Component build(BuildContext context) {
    final size = {'width': '${media.width}', 'height': '${media.height}'};
    return switch (media.kind) {
      MediaKind.image => img(
          src: media.src,
          alt: media.alt,
          classes: classes,
          attributes: {...size, if (!eager) 'loading': 'lazy', 'decoding': 'async'},
        ),
      MediaKind.video => video(
          [],
          classes: classes,
          attributes: {
            ...size,
            'src': media.src,
            'poster': ?media.poster,
            'aria-label': media.alt,
            'autoplay': '',
            'muted': '',
            'loop': '',
            'playsinline': '',
            'preload': eager ? 'auto' : 'metadata',
            // Browsers only autoplay muted video; set the property too, not just the attribute.
            'oncanplay': 'this.muted=true;this.play().catch(function(){})',
          },
        ),
    };
  }
}
