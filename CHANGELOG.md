## 1.0.1

- Use forward slashes for generated file paths (fixes `PathNotFoundException` on macOS/Linux).
- `flutter analyze`: info-level lints are no longer reported as a failed step.
- Apply `dart format` across `bin/` and `lib/` (fixes pub.dev static analysis score).

## 1.0.0

- Initial release of Raíz (Project Genesis Engine).
- `raiz create <name>` with template profiles: `basic`, `complete`, `store`.
- Material 3 theming with `ColorScheme.fromSeed` and optional dark theme.
- Generates CI/CD (GitHub Actions), model tests, and branded README.
- Git init + optional remote push after generation.
