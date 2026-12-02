# red-template-product-spec

Plantilla [copier](https://copier.readthedocs.io/) que genera el repositorio `<producto>-spec` de un producto Red Factory: `product.yaml`, la estructura de `spec/`, `docs/` y `e2e/`, y su `AGENTS.md`.

## Uso normal

No se usa directamente: la usa `factory product init`, que además valida `product.yaml`, sincroniza las skills de IA y crea el repositorio en GitHub.

```powershell
factory product init demo --mode solo --profile standard --owner product:<usuario> --owner tech_lead:<usuario>
```

## Uso manual (solo para probar la plantilla)

```powershell
uvx copier copy --vcs-ref v0.2.0 gh:RedSock-svc/red-template-product-spec demo-spec
```

Copier pregunta los datos del producto. Después, valida y completa el resultado con `factory skills sync` dentro de `demo-spec`.

## Qué contiene

| Ruta | Qué es |
|---|---|
| `copier.yml` | Preguntas: `product`, `mode`, `profile`, `owners_*` y `factory_version` |
| `managed-files.txt` | Archivos que el producto no edita a mano (solo cambian con `copier update`) |
| `template/` | Lo que se copia a cada `<producto>-spec`, incluido su CI `.github/workflows/spec.yml` |
| `.github/workflows/ci-template.yml` | CI de la plantilla: genera una spec con copier y comprueba que pasa `factory check spec` |

El CI de la plantilla y el de cada producto necesitan la variable `FACTORY_READER_CLIENT_ID` y el secreto `FACTORY_READER_PRIVATE_KEY` de la App `red-factory-reader` (guía F2 de `red-factory`).

Las decisiones de diseño están en [red-factory/docs](https://github.com/RedSock-svc/red-factory/tree/main/docs): doc 12 §3 y la guía de la Fase 1.

## Reglas

- Las skills de IA **no** viven aquí: llegan con `factory skills sync` desde `red-factory`.
- Cada versión publicada es un tag `vX.Y.Z` con su entrada en [CHANGELOG.md](CHANGELOG.md).
- Todo cambio entra por Pull Request.
