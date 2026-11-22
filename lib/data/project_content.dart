import '../models/external_link.dart';
import '../models/media.dart';
import '../models/project.dart';
import '../models/project_note.dart';

const _github = 'https://github.com/jerryfemi';

/// Every project on the site, in the order it should appear.
///
/// GitHub links point at the profile until each repo's URL is filled in.
const projectContent = <Project>[
  Project(
    slug: 'gameverse',
    name: 'GameVerse',
    tagline: 'Quick 1v1 games you play with friends in the browser.',
    summary: 'iMessage games only work on iPhones. I built a version everyone can play, with live 1v1 '
        'matches, chat, and match history.',
    category: ProjectCategory.game,
    status: ProjectStatus.live,
    tier: ProjectTier.featured,
    role: 'Everything: design, game code and backend',
    stack: ['Flutter web', 'Flame', 'Forge2D', 'Firebase', 'SoLoud (WebAssembly)'],
    highlights: [
      ProjectNote('Five games, one codebase', 'Hoops, Darts, Archery, Paintball and Tiki Counter, all in Flutter Web.'),
      ProjectNote('Live multiplayer', 'Your opponent sees every shot as it happens, synced through Firebase.'),
      ProjectNote('Smooth on mid-range phones', 'Custom 3D ball physics held at 60 frames a second in mobile browsers.'),
    ],
    challenges: [
      ProjectNote(
        'A 3D shot on a 2D engine',
        'The ball flies in 3D and is drawn in 2D, so it has to pass behind the rim, then in front of the net, in '
            'the right order every frame. I wrote my own ballistics and a depth-sorted layer order so swishes and '
            'rim-outs look right.',
      ),
      ProjectNote(
        '60 frames a second in mobile browsers',
        'No new objects in the render loop, cached paints, and a capped pixel ratio so cheaper Android phones '
            'keep up with the ball shader.',
      ),
      ProjectNote(
        'Sound with no delay',
        'Browser audio players lag on phones, so every hit sound is loaded into memory up front and played '
            'through a C++ mixer compiled to WebAssembly.',
      ),
    ],
    cover: Media.image('images/gameverse/hoops.webp', alt: 'Hoops: a shot on fire, seven in a row', width: 1213, height: 758),
    gallery: [
      Media.image('images/gameverse/hoops-poster.webp', alt: 'Hoops on a phone screen', width: 834, height: 958),
      Media.image('images/gameverse/darts.webp', alt: 'The Darts board on a walnut wall', width: 1000, height: 750),
      Media.image('images/gameverse/archery.webp', alt: 'Archery in a park, with the wind shown', width: 1100, height: 631),
      Media.image('images/gameverse/paintball.webp', alt: 'Paintball: a player behind tyre cover', width: 1000, height: 750),
      Media.image('images/gameverse/tiki-counter.webp', alt: 'Tiki Counter: passing moves drawn on a pitch', width: 1280, height: 800),
    ],
    links: [
      ExternalLink(label: 'Play GameVerse', url: 'https://dunkverse.web.app', kind: LinkKind.live),
      ExternalLink(label: 'Read how I built it', url: '/work/gameverse', kind: LinkKind.caseStudy),
    ],
  ),
  Project(
    slug: 'remi',
    name: 'Remi',
    tagline: 'A WhatsApp bot that writes receipts for small businesses.',
    summary: 'Type a sale, send a voice note or snap a handwritten list, and get a PDF receipt back in seconds. '
        'Live, with real payments.',
    category: ProjectCategory.saas,
    status: ProjectStatus.live,
    tier: ProjectTier.featured,
    palette: ProjectPalette.paper,
    role: 'Built and run it: bot, receipt layouts, payments, landing page',
    stack: ['Dart Frog', 'Gemini', 'WhatsApp Cloud API', 'Firestore', 'Jaspr'],
    highlights: [
      ProjectNote('Three ways in', 'Text, voice notes and photos of handwritten lists all become the same receipt.'),
      ProjectNote('Four layouts', 'Each drawn in code with the pdf package, as a receipt and an invoice.'),
      ProjectNote('Teams and payments', 'Staff share one ledger, the owner sees who sold what, and Premium is paid in naira or dollars.'),
    ],
    challenges: [
      ProjectNote(
        'Old messages after downtime',
        'When the server woke up, WhatsApp re-sent messages it had already given up on. The webhook now skips '
            'anything older than ten minutes and drops repeats.',
      ),
      ProjectNote(
        'Payments that apply exactly once',
        'A payment can be confirmed by the provider\'s webhook and by the user tapping "Verify". Both go through '
            'one step that records each checkout, so nobody gets charged once and upgraded twice.',
      ),
    ],
    cover: Media.image('images/remi/chat-to-receipt.webp', alt: 'A WhatsApp sale turning into a PDF receipt', width: 1600, height: 900),
    links: [
      ExternalLink(label: 'Try Remi', url: 'https://remireceipts.web.app', kind: LinkKind.live),
      ExternalLink(label: 'Read how I built it', url: '/work/remi', kind: LinkKind.caseStudy),
    ],
  ),
  Project(
    slug: 'glidemenu',
    name: 'GlideMenu',
    tagline: 'An open-source drag-to-select menu for Flutter, like iOS and Telegram.',
    summary: 'Spring physics and haptics, so you pick an action without lifting your finger.',
    category: ProjectCategory.package,
    status: ProjectStatus.sourceOnly,
    tier: ProjectTier.more,
    stack: ['Flutter package', 'motor (spring physics)'],
    links: [ExternalLink(label: 'GitHub', url: _github, kind: LinkKind.github)],
  ),
  Project(
    slug: 'crypto-wallet',
    name: 'Crypto Wallet',
    tagline: 'Live prices over WebSockets, charts, and QR send and receive.',
    summary: 'A wallet with simulated funds, real-time prices from Coinbase and charts from CoinGecko.',
    category: ProjectCategory.app,
    status: ProjectStatus.sourceOnly,
    tier: ProjectTier.more,
    stack: ['Flutter', 'Riverpod', 'Firestore', 'WebSockets'],
    links: [ExternalLink(label: 'GitHub', url: _github, kind: LinkKind.github)],
  ),
  Project(
    slug: 'streamvault',
    name: 'StreamVault',
    tagline: 'An IPTV player with its own playlist parser and channel guide.',
    summary: 'Hardware-accelerated playback, an M3U and XMLTV parser, and an offline cache for the guide.',
    category: ProjectCategory.app,
    status: ProjectStatus.sourceOnly,
    tier: ProjectTier.more,
    stack: ['Flutter', 'media_kit', 'Hive'],
    links: [ExternalLink(label: 'GitHub', url: _github, kind: LinkKind.github)],
  ),
  Project(
    slug: 'social',
    name: 'Social',
    tagline: 'A chat app that works offline first, with voice notes and link previews.',
    summary: 'Messages save locally and sync to Firestore in the background, so the app feels instant.',
    category: ProjectCategory.app,
    status: ProjectStatus.sourceOnly,
    tier: ProjectTier.also,
    stack: ['Flutter', 'Hive', 'Firestore', 'FCM'],
    links: [ExternalLink(label: 'GitHub', url: _github, kind: LinkKind.github)],
  ),
  Project(
    slug: 'property-manager',
    name: 'Property Manager',
    tagline: 'Four user roles, lease tracking and server-checked payments.',
    summary: 'Guests, tenants, staff and admins each get their own dashboard; payments are verified on the server.',
    category: ProjectCategory.app,
    status: ProjectStatus.inProgress,
    tier: ProjectTier.also,
    stack: ['Flutter', 'Firebase', 'Cloud Functions (TypeScript)', 'Paystack'],
    links: [ExternalLink(label: 'GitHub', url: _github, kind: LinkKind.github)],
  ),
  Project(
    slug: 'quotesy',
    name: 'Quotesy',
    tagline: 'A calm app for finding and reading quotes.',
    summary: 'A minimal reading experience, with quotes checked through an AI editorial step.',
    category: ProjectCategory.app,
    status: ProjectStatus.sourceOnly,
    tier: ProjectTier.also,
    stack: ['Flutter'],
    links: [ExternalLink(label: 'GitHub', url: _github, kind: LinkKind.github)],
  ),
  Project(
    slug: 'buddy',
    name: 'Buddy',
    tagline: 'Notes, tasks and calendar in one place, synced across devices.',
    summary: 'A local-first sync engine on Hive with Firebase as the backup.',
    category: ProjectCategory.app,
    status: ProjectStatus.sourceOnly,
    tier: ProjectTier.also,
    stack: ['Flutter', 'Hive', 'Firebase'],
    links: [ExternalLink(label: 'GitHub', url: _github, kind: LinkKind.github)],
  ),
  // Hidden until it's finished; then it becomes the third featured project.
  Project(
    slug: 'bezel',
    name: 'Bezel',
    tagline: 'Turns screenshots and recordings into animated device mockups.',
    summary: 'A browser studio with a timeline editor, a draggable canvas and video export.',
    category: ProjectCategory.tool,
    status: ProjectStatus.inProgress,
    tier: ProjectTier.hidden,
    stack: ['Flutter web', 'FFmpeg', 'Riverpod', 'Hive'],
    links: [ExternalLink(label: 'GitHub', url: _github, kind: LinkKind.github)],
  ),
];
