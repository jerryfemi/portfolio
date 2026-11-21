import '../models/credential.dart';
import '../models/external_link.dart';
import '../models/profile.dart';

/// Everything about Jeremiah that isn't a project. Edit the words here; the
/// pages read from it.
const profileContent = Profile(
  name: 'Jeremiah Kehinde',
  role: 'Flutter developer',
  intro: 'I build Flutter apps that stay fast on any phone. My latest is GameVerse, a live multiplayer '
      'game platform that runs in the browser for iPhone and Android players alike.',
  availability: 'Open to Flutter roles',
  email: ExternalLink.email('jeremiaholuwafemi16@gmail.com'),
  socials: [
    ExternalLink(label: 'GitHub', url: 'https://github.com/jerryfemi', kind: LinkKind.social),
    ExternalLink(label: 'LinkedIn', url: 'https://www.linkedin.com/in/jeremiah-kehinde', kind: LinkKind.social),
    ExternalLink(label: 'X', url: 'https://x.com/Pope_mk14', kind: LinkKind.social),
  ],
  skills: ['Flutter', 'Dart', 'Riverpod', 'Firebase', 'Flame', 'Hive', 'GoRouter', 'Git'],
  about: [
    'I write Flutter and Dart every day, with Riverpod for state and Firebase for auth, data and hosting.',
    'I care about how an app feels: fast first load, steady frame rate, and feedback the moment you tap.',
    'Two years of building cross-platform apps, from an open-source gesture package to a WhatsApp bot '
        'that takes real payments.',
  ],
  credentials: [
    Credential(
      title: 'The Complete Flutter & Dart Bootcamp',
      issuer: 'Udemy',
      detail: '50+ hours',
      // TODO(jeremiah): add the certificate URL.
    ),
  ],
  cv: ExternalLink(label: 'CV (PDF)', url: 'files/jeremiah-kehinde-cv.pdf', kind: LinkKind.download),
  // TODO(jeremiah): add a photo at web/images/me.webp and set it here.
  photo: null,
);
