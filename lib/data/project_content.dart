import '../models/external_link.dart';
import '../models/media.dart';
import '../models/project.dart';
import '../models/project_note.dart';

const _github = 'https://github.com/jerryfemi';

/// Every project on the site, in the order it should appear.
///
const projectContent = <Project>[
  Project(
    slug: 'bezel',
    name: 'Bezel',
    tagline: 'Turns screenshots and screen recordings into 3D device mockups, still or moving.',
    summary: 'Drop in a screenshot or a recording and get it back on a real iPhone, iPad or MacBook. Turn, tilt '
        'and zoom it on a timeline, add captions and music, and export video or App Store screenshot sets, all '
        'in the browser.',
    category: ProjectCategory.tool,
    status: ProjectStatus.live,
    tier: ProjectTier.featured,
    palette: ProjectPalette.blue,
    role: 'Everything: design, the editor, the 3D scene and the landing page',
    stack: ['Flutter web', 'Three.js (JS interop)', 'Riverpod', 'Hive', 'FFmpeg', 'Jaspr'],
    highlights: [
      ProjectNote('Real 3D devices', 'Your screen sits on a lit 3D phone, tablet or laptop that you can turn, tilt and zoom.'),
      ProjectNote('A timeline editor', 'Keyframes with easing, captions in four typefaces, music and sound, exported as MP4, WebM or GIF up to 4K.'),
      ProjectNote('Store screenshot sets', 'Lay out a whole App Store page on one canvas and export every size the stores ask for.'),
    ],
    challenges: [
      ProjectNote(
        'Two programs pretending to be one',
        'The editor (panels, timeline, inspector) is Flutter web. The device, the lighting and everything that '
            'ends up in the export is a Three.js scene that Flutter talks to through JS interop. Getting each to '
            'work was fine. The hard part was the seams between them.',
      ),
      ProjectNote(
        'Who owns a click',
        'The 3D view sits under Flutter\'s widgets, so every drag wanted to rotate the phone, even drags meant to '
            'move a text box or pull its handle. Every interactive Flutter element got its own pointer shield, in a '
            'fixed order: handles, then text boxes, then the device, then empty canvas. Grabbing the phone during '
            'playback did nothing either, because each frame re-applied the keyframed pose. Grabbing now pauses '
            'playback first.',
      ),
      ProjectNote(
        'What you see is what you export',
        'Text is typed in a Flutter text field but drawn into the video by the scene\'s canvas. The same styled '
            'runs (fonts, sizes, colours, line breaks) have to lay out the same way in two different text engines, '
            'or the export won\'t match the editor.',
      ),
      ProjectNote(
        'No server',
        'Every export (MP4, GIF, PNG and zipped App Store sets) is encoded on the user\'s own machine. That meant '
            'small, unglamorous fixes, like writing PNGs without an alpha channel, because the App Store rejects '
            'screenshots that have one.',
      ),
    ],
    cover: Media.video('videos/bezel-promo.mp4', alt: 'Bezel in action: adding a screenshot, captions and motion, then exporting', poster: 'videos/bezel-promo-poster.webp', width: 1280, height: 720),
    heroMedia: Media.video('videos/bezel-hero.mp4', alt: 'A running app on a 3D iPhone, made in Bezel', poster: 'videos/bezel-hero-poster.webp', width: 540, height: 960),
    gallery: [
      Media.image('images/bezel/landing.webp', alt: 'A MacBook and two iPhones showing app screens in 3D', width: 1876, height: 899),
      Media.image('images/bezel/studio.webp', alt: 'The Bezel studio: a running app on a 3D iPhone, with the video settings open', width: 1920, height: 1028),
      Media.image('images/bezel/studio-media.webp', alt: 'The media panel, with screenshots ready to put on the device', width: 1920, height: 1028),
      Media.image('images/bezel/home.webp', alt: 'Bezel\'s home screen with recent projects and a store screenshot set', width: 1920, height: 1028),
      Media.image('images/bezel/landing-motion.webp', alt: 'The landing page: a phone on a timeline with caption, screen, motion and music tracks', width: 1875, height: 901),
    ],
    links: [
      ExternalLink(label: 'Open Bezel', url: 'https://bezel-3d.web.app', kind: LinkKind.live),
      ExternalLink(label: 'GitHub', url: '$_github/bezel', kind: LinkKind.github),
      ExternalLink(label: 'Read how I built it', url: '/work/bezel', kind: LinkKind.caseStudy),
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
      ExternalLink(label: 'GitHub', url: '$_github/receiptBot', kind: LinkKind.github),
      ExternalLink(label: 'Read how I built it', url: '/work/remi', kind: LinkKind.caseStudy),
    ],
  ),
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
    cover: Media.image('images/gameverse/lobby.webp', alt: 'The GameVerse lobby: a featured Paintball duel, your matches, and all games', width: 892, height: 700),
    gallery: [
      Media.image('images/gameverse/lobby-full.webp', alt: 'The full GameVerse lobby with all five games', width: 892, height: 1033),
      Media.image('images/gameverse/play-hoops.webp', alt: 'Hoops in play: sixty seconds against your best score', width: 895, height: 684),
      Media.image('images/gameverse/play-archery.webp', alt: 'Archery in play: reading a 12 mph wind at 50 ft', width: 890, height: 687),
      Media.image('images/gameverse/play-darts.webp', alt: 'Darts in play: three darts in the board, round two', width: 894, height: 686),
      Media.image('images/gameverse/hoops-poster.webp', alt: 'Hoops on a phone screen', width: 834, height: 958),
      Media.image('images/gameverse/paintball.webp', alt: 'Paintball: a player behind tyre cover', width: 1000, height: 750),
      Media.image('images/gameverse/tiki-counter.webp', alt: 'Tiki Counter: passing moves drawn on a pitch', width: 1280, height: 800),
    ],
    links: [
      ExternalLink(label: 'Play GameVerse', url: 'https://dunkverse.web.app', kind: LinkKind.live),
      ExternalLink(label: 'GitHub', url: '$_github/gameverse', kind: LinkKind.github),
      ExternalLink(label: 'Read how I built it', url: '/work/gameverse', kind: LinkKind.caseStudy),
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
    links: [ExternalLink(label: 'GitHub', url: '$_github/glide_menu', kind: LinkKind.github)],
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
    links: [ExternalLink(label: 'GitHub', url: '$_github/wallet', kind: LinkKind.github)],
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
    links: [ExternalLink(label: 'GitHub', url: '$_github/StreamVault', kind: LinkKind.github)],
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
    links: [ExternalLink(label: 'GitHub', url: '$_github/Social', kind: LinkKind.github)],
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
    links: [ExternalLink(label: 'GitHub', url: '$_github/property_management_app', kind: LinkKind.github)],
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
    links: [ExternalLink(label: 'GitHub', url: '$_github/quotesy-app', kind: LinkKind.github)],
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
    links: [ExternalLink(label: 'GitHub', url: '$_github/Buddy', kind: LinkKind.github)],
  ),
  // Hidden until it's finished; then it becomes the third featured project.
];
