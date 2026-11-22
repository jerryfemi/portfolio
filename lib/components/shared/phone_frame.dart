import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../models/media.dart';
import 'media_view.dart';

/// A plain dark phone outline with a screenshot or clip inside.
class PhoneFrame extends StatelessComponent {
  const PhoneFrame(this.screen, {super.key});

  final Media screen;

  @override
  Component build(BuildContext context) {
    return div(classes: 'phone', [
      div(classes: 'phone-screen', [MediaView(screen, classes: 'fill', eager: true)]),
    ]);
  }
}
