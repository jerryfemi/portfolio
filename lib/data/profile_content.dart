import '../models/external_link.dart';
import '../models/media.dart';
import '../models/profile.dart';
import '../models/project_note.dart';

/// Everything about Jeremiah that isn't a project. Edit the words here; the
/// pages read from it.
const profileContent = Profile(
  name: 'Jeremiah Kehinde',
  role: 'Flutter developer',
  intro: 'I build Flutter apps and web tools that feel good to use, and I ship them. A 3D mockup studio, '
      'a WhatsApp bot businesses pay for, and multiplayer games that run in any browser.',
  availability: 'Open to full-time roles and freelance projects',
  email: ExternalLink.email('jeremiaholuwafemi16@gmail.com'),
  socials: [
    ExternalLink(label: 'GitHub', url: 'https://github.com/jerryfemi', kind: LinkKind.social),
    ExternalLink(label: 'LinkedIn', url: 'https://www.linkedin.com/in/jeremiah-kehinde', kind: LinkKind.social),
    ExternalLink(label: 'X', url: 'https://x.com/Pope_mk14', kind: LinkKind.social),
  ],
  skills: ['Flutter', 'Dart', 'Riverpod', 'Firebase', 'Flame', 'Three.js', 'Dart Frog', 'Jaspr', 'Git'],
  about: [
    'I\'m a Flutter developer who cares about how an app feels: a fast first load, a steady frame rate, and '
        'a response the moment you tap.',
    'I\'ve spent the last three years building and shipping my own products end to end, from design to backend '
        'to payments. That means I\'m comfortable owning a feature from the first sketch to production, whether '
        'I\'m on a team or working with a client.',
  ],
  // The Udemy course is left off: three shipped products say more. Add it back here if wanted.
  credentials: [],
  services: [
    ProjectNote('Mobile apps', 'For iOS and Android from one Flutter codebase.'),
    ProjectNote('Web apps and tools', 'That load fast and work on any device.'),
    ProjectNote('The backend behind them', 'Firebase, payments, and WhatsApp or AI integrations.'),
  ],
  servicesNote: 'Have an app in mind? Email me what you need and when you need it, and I\'ll reply within a day.',
  cv: ExternalLink(label: 'CV (PDF)', url: 'files/jeremiah-kehinde-cv.pdf', kind: LinkKind.download),
  photo: Media.image('images/me.jpg', alt: 'Jeremiah Kehinde', width: 900, height: 1200),
);
