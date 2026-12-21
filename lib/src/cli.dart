import 'dart:io';

/// ANSI color codes and text styles for terminal output.
class Style {
  /// Resets all terminal styles.
  static String get reset => _ansi('0');

  /// Bold text.
  static String get bold => _ansi('1');

  /// Dimmed text.
  static String get dim => _ansi('2');

  /// Green foreground.
  static String get green => _ansi('32');

  /// Cyan foreground.
  static String get cyan => _ansi('36');

  /// Yellow foreground.
  static String get yellow => _ansi('33');

  /// Red foreground.
  static String get red => _ansi('31');

  /// Magenta foreground.
  static String get magenta => _ansi('35');

  static String _ansi(String code) {
    try {
      return stdout.hasTerminal
          ? '\x1b[$code'
                'm'
          : '';
    } catch (_) {
      return '';
    }
  }

  /// Wraps [s] in green.
  static String greenText(String s) => '$green$s$reset';

  /// Wraps [s] in cyan.
  static String cyanText(String s) => '$cyan$s$reset';

  /// Wraps [s] in yellow.
  static String yellowText(String s) => '$yellow$s$reset';

  /// Wraps [s] in red.
  static String redText(String s) => '$red$s$reset';

  /// Wraps [s] in dim.
  static String dimText(String s) => '$dim$s$reset';

  /// Wraps [s] in bold.
  static String boldText(String s) => '$bold$s$reset';

  /// Wraps [s] in magenta.
  static String magentaText(String s) => '$magenta$s$reset';

  /// Green check mark.
  static String checkMark = greenText('✅');

  /// Red cross mark.
  static String crossMark = redText('❌');

  /// Cyan bullet.
  static String bullet = cyanText('•');
}

/// Prints a progress step line.
void step(String s) {
  print('   ${Style.bullet} $s');
}

/// Prints a success line.
void success(String s) {
  print('   ${Style.checkMark} $s');
}

/// Prints a failure line.
void fail(String s) {
  print('   ${Style.crossMark} $s');
}

// ─── Convenience top-level functions ─────────────────────────────

/// Red shorthand for [Style.redText].
String red(String s) => Style.redText(s);

/// Green shorthand for [Style.greenText].
String green(String s) => Style.greenText(s);

/// Cyan shorthand for [Style.cyanText].
String cyan(String s) => Style.cyanText(s);

/// Yellow shorthand for [Style.yellowText].
String yellow(String s) => Style.yellowText(s);

/// Bold shorthand for [Style.boldText].
String bold(String s) => Style.boldText(s);

/// Dim shorthand for [Style.dimText].
String dim(String s) => Style.dimText(s);

/// Magenta shorthand for [Style.magentaText].
String magenta(String s) => Style.magentaText(s);

/// Prints the Raíz banner.
void banner() {
  print('''
${Style.cyanText('  ╔══════════════════════════════════════╗')}
${Style.cyanText('  ║')}          ${Style.boldText('RAÍZ')} v1.1.1            ${Style.cyanText('║')}
${Style.cyanText('  ║')}   ${Style.dimText('Project Genesis Engine')}     ${Style.cyanText('║')}
${Style.cyanText('  ╚══════════════════════════════════════╝')}
''');
}

/// Prints the CLI usage help.
void usage() {
  print('''
${Style.boldText('Usage:')}
  dart run raiz create <project_name> [options]

${Style.boldText('Options:')}
  -c, --seed-color     ColorScheme.fromSeed hex (default: 0xFF1976D2)
  -t, --title          Project display title (defaults from name)
  -d, --description    Project description
  -p, --profile        Template profile: ${Style.dimText('basic')}, complete, store (default: basic)
  -o, --org            Org identifier (default: com.raiz)
  -k, --dark           Include dark theme
  -r, --remote         Git remote URL to push
  -w, --path           Parent directory (defaults to current dir)
      --no-git         Skip git init
      --no-install     Skip flutter pub get
  -s, --spec           Generate SPEC.md with business rules + MVP features
      --spec-file      Text/markdown brief to seed SPEC.md
  -h, --help           Show this help

${Style.boldText('Profiles:')}
  ${Style.cyanText('basic')}     Simple Material 3 app with CI/CD + tests
  ${Style.cyanText('complete')} Full app with go_router, Provider, theme file
  ${Style.cyanText('store')}    E-commerce scaffold with cart + products + checkout

${Style.boldText('Examples:')}
  dart run raiz create my_app
  dart run raiz create my_app -c 0xFF2E7D32 -t "My App"
  dart run raiz create my_app -p complete -k -r https://github.com/u/r.git
  dart run raiz create my_store -p store -c 0xFFFF6347

${Style.dimText('Next Stop China · We Empower · Raíz')}
''');
}
