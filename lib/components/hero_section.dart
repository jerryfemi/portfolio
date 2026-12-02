import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../models/external_link.dart';
import '../models/project.dart';
import '../state/portfolio_scope.dart';
import 'shared/link_out.dart';
import 'shared/media_view.dart';
import 'shared/phone_frame.dart';

/// Name, intro, the two main actions, and the lead project on a phone.
class HeroSection extends StatelessComponent {
  const HeroSection({super.key});

  @override
  Component build(BuildContext context) {
    final repo = PortfolioScope.of(context);
    final profile = repo.profile;
    final lead = repo.byTier(ProjectTier.featured).firstOrNull;
    final play = lead?.linkOf(LinkKind.live);
    final screen = lead == null || lead.gallery.isEmpty ? null : lead.gallery.first;

    return section(classes: 'wrap hero', [
      div(classes: 'hero-copy', [
        div(classes: 'hero-tag', [
          if (profile.photo case final photo?)
            MediaView(photo, classes: 'avatar', eager: true)
          else
            span(classes: 'avatar avatar-empty', attributes: const {'aria-hidden': 'true'}, []),
          span([.text('${profile.role}${profile.availability.isEmpty ? '' : ', ${profile.availability.toLowerCase()}'}')]),
        ]),
        h1(classes: 'display hero-name', [
          for (final (i, word) in profile.name.split(' ').indexed) ...[if (i > 0) br(), .text(word)],
        ]),
        p(classes: 'hero-intro', [.text(profile.intro)]),
        div(classes: 'actions', [
          if (play != null) LinkOut(play, classes: 'pill pill-solid'),
          LinkOut(profile.email, classes: 'pill pill-outline', label: 'Email me'),
        ]),
      ]),
      if (lead?.heroMedia case final clip?)
        div(classes: 'hero-clip', [MediaView(clip, classes: 'fill', eager: true)])
      else if (screen != null)
        div(classes: 'hero-phone', [PhoneFrame(screen)]),
    ]);
  }
}
