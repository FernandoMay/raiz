/// Template profile for generated projects.
enum RaizProfile {
  /// Simple app with Material 3, CI/CD, tests
  basic('basic', 'Simple Material 3 app with CI/CD'),

  /// Full app with routing, state management, theme
  complete('complete', 'Full app with go_router + Provider + theme file'),

  /// E-commerce scaffold with cart, products, checkout
  store('store', 'E-commerce app with cart + products + checkout');

  /// Machine-readable profile id (`basic`, `complete`, `store`).
  final String id;

  /// Short human description of what the profile generates.
  final String description;
  const RaizProfile(this.id, this.description);

  /// Maps a CLI string to a profile, falling back to [RaizProfile.basic].
  static RaizProfile fromString(String s) {
    return switch (s.toLowerCase()) {
      'complete' => complete,
      'store' => store,
      _ => basic,
    };
  }
}

/// Configuration for a single project generation.
class ProjectConfig {
  /// Project (and folder) name, usually `snake_case`.
  final String name;

  /// Optional display title; defaults to a title-cased [name].
  final String? title;

  /// One-line project description used in README and SPEC.
  final String? description;

  /// Brand seed color for `ColorScheme.fromSeed` (hex string).
  final String seedColor;

  /// Organization identifier for the platform folders (e.g. `com.raiz`).
  final String org;

  /// Whether the generated app includes a dark theme.
  final bool darkTheme;

  /// Optional git remote URL to push the first commit to.
  final String? remote;

  /// Parent directory for the generated project (defaults to cwd).
  final String? path;

  /// Template profile to generate.
  final RaizProfile profile;

  /// Skip `git init` + initial commit.
  final bool skipGit;

  /// Skip `flutter pub get` after generation.
  final bool skipInstall;

  /// Generate a `SPEC.md` with business rules and MVP features.
  final bool generateSpec;

  /// Optional long brief (markdown/text) used to seed `SPEC.md`.
  final String? specBrief;

  /// Creates a generation configuration.
  ProjectConfig({
    required this.name,
    this.title,
    this.description,
    this.seedColor = '0xFF1976D2',
    this.org = 'com.raiz',
    this.darkTheme = false,
    this.remote,
    this.path,
    this.profile = RaizProfile.basic,
    this.skipGit = false,
    this.skipInstall = false,
    this.generateSpec = false,
    this.specBrief,
  });

  /// Human-readable project title.
  String get projectTitle =>
      title ??
      name.split('_').map((w) => w[0].toUpperCase() + w.substring(1)).join(' ');

  /// Dart Color literal for the seed color.
  ///
  /// Strips `0x`, `0xFF` and `#` prefixes and adds `0xFF`.
  String get seedColorLiteral {
    var raw = seedColor
        .replaceAll(RegExp(r'^0x', caseSensitive: false), '')
        .replaceAll('#', '');
    if (raw.length > 6) raw = raw.substring(raw.length - 6);
    return 'Color(0xFF$raw)';
  }
}
