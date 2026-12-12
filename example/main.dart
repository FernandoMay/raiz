import 'package:raiz/raiz.dart';

/// Minimal programmatic example.
///
/// `RaizGenerator` shells out to the Flutter SDK, so actually generating a
/// project requires Flutter to be installed on the machine.
void main() {
  final config = ProjectConfig(
    name: 'demo_app',
    title: 'Demo',
    seedColor: '0xFF2E7D32',
  );

  print('Project: ${config.projectTitle} (seed ${config.seedColor})');

  // Uncomment to generate the project on disk:
  // RaizGenerator(config).generate();
}
