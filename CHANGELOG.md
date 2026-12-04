# Changelog

Todos los cambios relevantes de `red-template-product-spec` se registran en este archivo.

El formato sigue [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y el proyecto usa [versionado semántico](https://semver.org/lang/es/).

## [Unreleased]

## [0.3.1] - 2026-12-04

### Fixed

- El `.gitignore` del producto ignora las carpetas de los editores (`.idea/` y `.vscode/`), igual que el resto de repos. Antes podían acabar en el repositorio con un `git add .`.

## [0.3.0] - 2026-12-03

### Changed

- `spec.yml` ya no fija `flow-spec.yml@v0.3.0` a mano: usa `@v<factory_version>`, la misma versión de `product.yaml`. Un producto que pasa a otra versión de `factory` con `copier update` cambia también de flujo. En la plantilla el archivo pasa a ser `spec.yml.jinja`; las expresiones `${{ }}` de GitHub Actions van entre `{% raw %}` y `{% endraw %}`.
- `factory_version` por defecto pasa a `0.4.0` y se valida que tenga el formato `X.Y.Z` (sin `v`), porque también forma el tag de `flow-spec.yml`.

## [0.2.0] - 2026-12-02

Fase 2 de Red Factory (publicar la spec): cada `<producto>-spec` revisa su spec en el CI y publica sus versiones al fusionar.

### Added

- `.github/workflows/spec.yml` en cada producto: llama a `flow-spec.yml@v0.3.0` de `red-factory` (`factory check spec` en los PR, `factory spec release` en `main`). Se repite al cambiar el título o la etiqueta `light-clarification`.
- `.github/workflows/ci-template.yml`: genera una spec con copier desde el commit del PR (solo/standard y scale/regulated), la revisa con `factory check spec` y comprueba que `spec.yml` usa la misma versión que `factory_version`.
- `AGENTS.md` del producto: `factory check spec` y cómo se publican las versiones.

### Changed

- `factory_version` por defecto pasa a `0.3.0`.
- `managed-files.txt` incluye `.github/workflows/spec.yml`.

## [0.1.0] - 2026-12-01

Primera versión (Fase 1 de Red Factory).

### Added

- `copier.yml` con las preguntas del producto: nombre, modo, perfil, responsables y versión de `factory`.
- `product.yaml` inicial sin componentes (llegan en Fase 3).
- Estructura de `spec/`, `docs/` y `e2e/` según FAC-001, con `AGENTS.md` y `README.md`.
- Línea base `NFR-BASE-001` a `NFR-BASE-007` en `spec/requirements/base.yaml`.
- Plantillas de caso de uso, escenarios Gherkin y ADR en `docs/templates/`.
- `managed-files.txt` con los archivos gestionados por la plantilla.

[Unreleased]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.3.1...HEAD
[0.3.1]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.3.0...v0.3.1
[0.3.0]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/RedSock-svc/red-template-product-spec/releases/tag/v0.1.0
