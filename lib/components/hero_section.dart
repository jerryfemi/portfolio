import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../state/portfolio_scope.dart';
import 'shared/link_out.dart';
import 'shared/media_view.dart';
import 'stack_orbit.dart';

/// Name, intro, the two main actions, and the stack orbiting a globe.
class HeroSection extends StatelessComponent {
  const HeroSection({super.key});

  @override
  Component build(BuildContext context) {
    final repo = PortfolioScope.of(context);
    final profile = repo.profile;

    return section(classes: 'wrap hero', [
      div(classes: 'hero-copy', [
        div(classes: 'hero-tag', [
          // No photo yet, so no empty circle either.
          if (profile.photo case final photo?) MediaView(photo, classes: 'avatar', eager: true),
          span([.text('${profile.role}${profile.availability.isEmpty ? '' : ' · ${profile.availability}'}')]),
        ]),
        h1(classes: 'display hero-name', [
          for (final (i, word) in profile.name.split(' ').indexed) ...[if (i > 0) br(), .text(word)],
        ]),
        p(classes: 'hero-intro', [.text(profile.intro)]),
        div(classes: 'actions', [
          LinkOut(profile.email, classes: 'pill pill-solid', label: 'Email me'),
          if (profile.cv case final cv?) LinkOut(cv, classes: 'pill pill-outline', label: 'Download CV'),
        ]),
      ]),
      StackOrbit(profile.skills),
    ]);
  }
}
