import '../models/external_link.dart';
import '../models/media.dart';
import '../models/profile.dart';
import '../models/project_note.dart';

/// Everything about Jeremiah that isn't a project. Edit the words here; the
/// pages read from it.
const profileContent = Profile(
  name: 'Jeremiah Kehinde',
  role: 'Flutter developer',
  intro: 'Flutter developer with 3 years of experience shipping live products end to end, from design and UI '
      'to backend, payments and deployment. I\'ve built a WhatsApp product with payments, a 3D mockup studio, '
      'and multiplayer games that hold 60 fps on mid-range phones.',
  availability: 'Open to full-time roles and freelance projects',
  email: ExternalLink.email('jeremiaholuwafemi16@gmail.com'),
  socials: [
    ExternalLink(label: 'GitHub', url: 'https://github.com/jerryfemi', kind: LinkKind.social),
    ExternalLink(label: 'LinkedIn', url: 'https://www.linkedin.com/in/jeremiah-kehinde', kind: LinkKind.social),
    ExternalLink(label: 'X', url: 'https://x.com/Pope_mk14', kind: LinkKind.social),
  ],
  skills: ['Flutter', 'Dart', 'Riverpod', 'Firebase', 'Flame', 'Three.js', 'Dart Frog', 'Jaspr', 'Git'],
  about: [
    'I\'ve spent three years building and shipping my own products, so I\'ve done every part of the job myself: '
        'the UI, state management, the backend, payments and deployment.',
    'The problems I like most are the ones users never see. Keeping a game at 60 fps on a cheap phone. Making '
        'sure a payment webhook and a user\'s tap can\'t charge someone twice. Getting a Flutter editor and a '
        'Three.js scene to behave like one app.',
    'Whether I\'m on a team or working with a client, I ship in small pieces, explain my decisions in plain '
        'language, and flag problems early instead of late.',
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
