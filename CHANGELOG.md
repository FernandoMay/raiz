## 1.1.1

- Add dartdoc comments across the public API (pub.dev documentation score).

## 1.1.0

- New `--spec` flag: generates `SPEC.md` with business rules, MVP feature table and acceptance criteria, adapted to the chosen profile.
- New `--spec-file` option: seeds `SPEC.md` from a text/markdown brief.
- README of generated projects links to `SPEC.md` when it exists.
- Fix: use forward slashes for generated file paths (works on macOS/Linux).
- Fix: `flutter analyze` info-level lints no longer reported as a failed step.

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
