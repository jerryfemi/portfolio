import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// The skills as chips orbiting a globe, on two rings turning opposite ways.
/// Decorative: the same skills are listed in About, so it's hidden from
/// screen readers.
class StackOrbit extends StatelessComponent {
  const StackOrbit(this.skills, {super.key});

  final List<String> skills;

  @override
  Component build(BuildContext context) {
    final split = (skills.length / 2).floor();
    return div(classes: 'orbit', attributes: const {'aria-hidden': 'true'}, [
      img(src: 'images/globe.svg', alt: '', classes: 'orbit-globe'),
      _ring('ring-inner', skills.take(split).toList(), -90),
      _ring('ring-outer', skills.skip(split).toList(), -54),
    ]);
  }

  /// Spreads [items] evenly round a ring, starting at [start] degrees.
  Component _ring(String classes, List<String> items, double start) {
    return div(classes: 'ring $classes', [
      for (final (i, item) in items.indexed)
        span(classes: 'chip', attributes: {'style': '--a: ${start + i * 360 / items.length}deg'}, [
          span(classes: 'chip-label', [span([.text(item)])]),
        ]),
    ]);
  }
}
