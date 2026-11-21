enum MediaKind { image, video }

/// An image or a short looping video, with the size it was exported at so the
/// page can reserve its space before it loads.
class Media {
  const Media.image(this.src, {required this.alt, required this.width, required this.height})
      : kind = MediaKind.image,
        poster = null;

  /// A silent, looping clip. [poster] shows while it loads and when motion is
  /// reduced.
  const Media.video(this.src, {required this.alt, required this.poster, required this.width, required this.height})
      : kind = MediaKind.video;

  final MediaKind kind;

  /// Path under `web/`, e.g. `images/gameverse/lobby.webp`.
  final String src;

  /// What the image shows, for screen readers.
  final String alt;
  final String? poster;
  final int width;
  final int height;

  double get aspectRatio => width / height;
}
