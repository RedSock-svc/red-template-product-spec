# Changelog

Todos los cambios relevantes de `red-template-product-spec` se registran en este archivo.

El formato sigue [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y el proyecto usa [versionado semántico](https://semver.org/lang/es/).

## [Unreleased]

## [0.6.3] - 2026-12-10

Las specs nuevas usan `factory` 0.13.0 y su `.gitignore` está completo.

### Changed

- `factory_version` por defecto pasa a `0.13.0`, la primera con `factory spec upgrade` para poner la spec al día.
- El `.gitignore` del producto ignora también los ajustes personales de los agentes de IA (`.claude/settings.local.json`), los temporales de vim (`*.swp`) y `desktop.ini` de Windows, igual que `red-factory`.
- El `.gitignore` del repositorio de la plantilla ignora secretos, editores, ajustes personales de agentes y archivos del sistema, no solo `/out/`.

## [0.6.2] - 2026-12-10

Las specs nuevas usan `factory` 0.12.0.

### Changed

- `factory_version` por defecto pasa a `0.12.0`: las specs nuevas reciben la skill `change-uc` y las mejoras de `product-discovery` y `specify-uc` (requisitos `NFR-` con cifra, *feature flags*, primera revisión de `threats.md`, glosario y retención de datos personales).

## [0.6.1] - 2026-12-09

Cobertura de errores y de acceso denegado en los escenarios (`factory` 0.9.0).

### Changed

- `docs/templates/use-case/acceptance.feature` trae un escenario `@backend @access-denied` y explica la cobertura que exige `factory` 0.9.0: cada código de `x-error-codes` de los contratos en algún escenario, y al menos un `@access-denied` si el caso de uso usa una operación protegida (`NFR-BASE-003`).
- `factory_version` por defecto pasa a `0.9.0`.

## [0.6.0] - 2026-12-09

`architecture.md` sin duplicados (FAC-008 de `red-factory`). Necesita `factory` 0.8.1.

### Added

- `product.yaml` escribe `modules: {}`: cada módulo de `spec/modules/` se declara ahí, con sus `owners` desde `mode: team`. Activa la regla `architecture` de `factory check spec`.

### Changed

- **Incompatible:** `docs/architecture.md` con la estructura de FAC-008: Visión (con métrica de éxito y guardarraíl), Alcance, Contexto (diagrama `mermaid` y tabla de externos declarados y previstos), Módulos, Componentes y comunicación (diagrama `mermaid`), Calidad y restricciones (si el producto es `regulated` o no es `solo`), Entornos (en `scale`), Decisiones (índice de ADRs) y Riesgos y preguntas abiertas (con la columna Dueño desde `team`). Lo que hay que rellenar va marcado con `‹rellenar: …›`, y las guías en comentarios HTML. Desaparecen la tabla de modo y perfil y las secciones Roles, Componentes, Contratos y Pantallas, que copiaban `product.yaml`, `roles.yaml` y `navigation.md`.
- `AGENTS.md` describe el nuevo `architecture.md`.
- `factory_version` por defecto pasa a `0.8.1`.
- `ci-template.yml` declara el módulo de ejemplo en `modules`, y `check-use-case-templates.sh` rellena `architecture.md` antes de revisar el caso de uso de ejemplo.

## [0.5.0] - 2026-12-08

La spec por capacidades (FAC-007 de `red-factory`). Necesita `factory` 0.7.0.

### Added

- Preguntas `locales` (idiomas del usuario final, `[es]` por defecto) y `with_e2e` (`false` por defecto) en `copier.yml`. Las responde `factory`: `product init` pasa `locales` y `with_e2e=true` si algún componente tiene `ui`, y `component add` activa `with_e2e` con el primer componente con `ui`.
- `product.yaml` escribe `locales`.
- `ci-template.yml` prueba una combinación con dos idiomas y `e2e/`, comprueba que `e2e/` solo llega con `with_e2e`, y pasa `factory check spec` sobre las plantillas de caso de uso, interfaz y navegación rellenadas (`.github/scripts/check-use-case-templates.sh`).

### Changed

- **Incompatible:** `e2e/` es condicional (`{% if with_e2e %}e2e{% endif %}`): una spec sin componentes con `ui` ya no la trae.
- **Incompatible:** `spec/requirements/base.yaml` aplica por capacidad: `NFR-BASE-006` (accesibilidad) a `capability:ui` y `NFR-BASE-007` (copias de seguridad) a `capability:stateful`.
- **Incompatible:** plantillas de `docs/templates/` en el formato de FAC-007:
  - `use-case/use-case.md`: `actors` (en lugar de `actor` y `trigger`), `publishes` y `status`.
  - `use-case/acceptance.feature`: un escenario por componente (`@backend`, `@web`) y etiquetas libres.
  - `screens/interface.md`: componente en el título si el nombre se repite, `Error` y `Éxito` como únicos estados obligatorios, `Sin conexión` con `offline` y la tabla de permisos con `device`.
  - `screens/navigation.md`: columna `Tipo` y `Ruta` opcional.
- `roles.yaml`, `texts.yaml`, `AGENTS.md`, `docs/architecture.md` y los comentarios de los contratos hablan de capacidades, `actors` e idiomas, no de `kind` ni de `actor`/`trigger`.
- `factory_version` por defecto pasa a `0.7.0`.

## [0.4.0] - 2026-12-04

La spec se organiza por módulos de negocio (FAC-006 de `red-factory`). Necesita `factory` 0.5.0, que además revisa roles, permisos, estados, eventos, procesos sin persona, notificaciones, pantallas y navegación (doc 11 §2.C y §2.G–K).

### Added

- `spec/modules/`: un módulo por área de negocio, con `domain.md`, `rules.md`, `texts.yaml`, `navigation.md` (si hay pantallas) y `use-cases/`.
- `spec/roles.yaml`: los roles del producto (vacío al nacer). El `actor` de cada caso de uso es uno de ellos y los contratos los citan en `x-roles`.
- Plantillas por carpetas en `docs/templates/`: `module/` (dominio con estados y transiciones, reglas y textos), `use-case/` (caso de uso y escenarios) y `screens/` (interfaz con sus 4 estados y navegación). También `contract.openapi.yaml`, con `x-roles`, `x-error-codes`, `ErrorResponse` y OpenID Connect, y `contract.asyncapi.yaml` (AsyncAPI 3) para los eventos.
- La cabecera del caso de uso trae `trigger` (procesos sin persona) y `notifications`; las transiciones, la columna `Emite`, y `texts.yaml`, el ejemplo de `notifications:`. `roles.yaml` explica el tipo `system`.
- `docs/architecture.md`: secciones de alcance (incluido y fuera de alcance), roles y pantallas.
- `ci-template.yml` copia las plantillas de módulo y de contrato a la spec generada y comprueba que pasan `factory check spec`.

### Changed

- **Estructura nueva:** `spec/domain/glossary.md` pasa a `spec/glossary.md` y `spec/texts/common.yaml` a `spec/texts.yaml`. Desaparecen `spec/use-cases/`, `spec/domain/`, `spec/rules/` y `spec/texts/`. Un producto existente se migra a mano siguiendo FAC-006 antes del `copier update`.
- Las plantillas de caso de uso y escenarios pasan a `docs/templates/use-case/`.
- `factory_version` por defecto pasa a `0.5.0`.
- `AGENTS.md` del producto explica la estructura por módulos y cómo copiar las plantillas.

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

[Unreleased]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.6.3...HEAD
[0.6.3]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.6.2...v0.6.3
[0.6.2]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.6.1...v0.6.2
[0.6.1]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.6.0...v0.6.1
[0.6.0]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.5.0...v0.6.0
[0.5.0]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.4.0...v0.5.0
[0.4.0]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.3.1...v0.4.0
[0.3.1]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.3.0...v0.3.1
[0.3.0]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/RedSock-svc/red-template-product-spec/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/RedSock-svc/red-template-product-spec/releases/tag/v0.1.0
