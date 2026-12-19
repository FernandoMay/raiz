import 'config.dart';

/// Renders the product & business spec for a generated project.
///
/// Deterministic on purpose: no LLM involved. It crosses the project
/// description with the chosen profile so a human (or a coding agent)
/// knows exactly what the scaffold already provides.
String renderSpecMarkdown(ProjectConfig cfg) {
  final title = cfg.projectTitle;
  final brief = cfg.specBrief?.trim();
  final description = (brief != null && brief.isNotEmpty)
      ? brief
      : (cfg.description?.trim().isNotEmpty == true
            ? cfg.description!.trim()
            : 'Definir problema, usuario objetivo y propuesta de valor.');

  final profile = cfg.profile;
  final listHint = switch (profile) {
    RaizProfile.basic => 'Partir desde `lib/main.dart` o extraer pantalla.',
    RaizProfile.complete => 'Conectar con `go_router` en `lib/router.dart`.',
    RaizProfile.store =>
      'Reutilizar el flujo de listado y carrito en `lib/screens/`.',
  };
  final storageHint = switch (profile) {
    RaizProfile.basic => 'Agregar capa de datos/repositorio antes de escalar.',
    RaizProfile.complete =>
      'Envolver detrás de repository + `ChangeNotifier` (`lib/providers/app_provider.dart`).',
    RaizProfile.store =>
      'Reusar `cart_provider` para estado y agregar persistencia al final.',
  };

  final architecture = switch (profile) {
    RaizProfile.basic =>
      '''
- **Entrada:** `lib/main.dart` (scaffold minimalista Material 3).
- **Estado y rutas:** No incluidos en `basic`; definir antes de agregar múltiples pantallas.
- **Modelos:** Cubiertos por `test/models_test.dart` como punto de partida.''',
    RaizProfile.complete =>
      '''
- **Tema:** `lib/theme/app_theme.dart` (`ColorScheme.fromSeed`, light + dark).
- **Rutas:** `lib/router.dart` (`go_router`; extender más allá de `/` y `/second`).
- **Estado:** `lib/providers/app_provider.dart` (`provider` / `ChangeNotifier` ya cableado; evitar mezclar Riverpod salvo decisión explícita).
- **Modelos:** `lib/models/item.dart` (base para serialización y tests).''',
    RaizProfile.store =>
      '''
- **Tema:** `lib/theme/app_theme.dart` (`ColorScheme.fromSeed`, light + dark).
- **Rutas:** `lib/router.dart` (`go_router`).
- **Estado:** `lib/providers/cart_provider.dart` + `app_provider.dart` (`provider` / `ChangeNotifier`).
- **Modelos:** `lib/models/product.dart` + `item.dart`.
- **Pantallas:** home, producto, carrito (`lib/screens/`).''',
  };

  return '''
# $title — Product & Business Spec

> Generado por `raiz` (`profile: ${profile.id}`, `org: ${cfg.org}`, `seed: ${cfg.seedColor}`, `dark_default: ${cfg.darkTheme}`).

## 1. Problema y alcance
$description

## 2. Reglas de negocio (por validar)
- **RN-01 (Integridad de datos):** Toda entidad principal debe validar campos obligatorios y estados permitidos antes de persistirse.
- **RN-02 (Trazabilidad temporal):** Registrar `createdAt` y `updatedAt` en UTC ISO-8601 para futuras migraciones o sincronización.
- **RN-03 (Tolerancia a fallos):** Errores de red, permisos o almacenamiento deben mostrarse con acción de reintento sin perder el estado actual.
- **RN-04 (Por dominio):** <!-- Completa límites de cuota, monedas, reglas fiscales o umbrales específicos de $title. -->

## 3. Features del MVP
| ID | Feature | Prioridad | Estado | Notas |
|---|---|---|---|---|
| F-01 | Flujo principal de consulta/listado | P0 | Pendiente | $listHint |
| F-02 | Alta, edición y eliminación básica | P0 | Pendiente | Validar inputs y feedback visual |
| F-03 | Persistencia local / caché inicial | P0 | Pendiente | $storageHint |
| F-04 | Búsqueda y filtros rápidos | P1 | Pendiente | Evitar bloqueos en el hilo UI |

## 4. Arquitectura y convenciones del scaffold
$architecture

## 5. Criterios de aceptación (Definition of Done)
- [ ] **AC-01:** `flutter analyze` sin errores bloqueantes.
- [ ] **AC-02:** Pruebas unitarias en `test/models_test.dart` en verde.
- [ ] **AC-03:** Pipeline `.github/workflows/flutter.yml` pasando (`analyze` + `test` + build).
- [ ] **AC-04:** Flujos P0 probados en modo claro y oscuro (`ThemeMode`).
''';
}
