# red-template-product-spec

Plantilla [copier](https://copier.readthedocs.io/) que genera el repositorio `<producto>-spec` de un producto Red Factory: `product.yaml`, la estructura de `spec/` y `docs/`, `e2e/` si algún componente tiene la capacidad `ui`, y su `AGENTS.md`.

## Uso normal

No se usa directamente: la usa `factory product init`, que además valida `product.yaml`, sincroniza las skills de IA y crea el repositorio en GitHub.

```powershell
factory product init demo --mode solo --profile standard --owner product:<usuario> --owner tech_lead:<usuario>
```

## Uso manual (solo para probar la plantilla)

```powershell
uvx copier copy --vcs-ref v0.4.0 gh:RedSock-svc/red-template-product-spec demo-spec
```

Copier pregunta los datos del producto. Después, valida y completa el resultado con `factory skills sync` dentro de `demo-spec`.

## Qué contiene

| Ruta | Qué es |
|---|---|
| `copier.yml` | Preguntas: `product`, `mode`, `profile`, `owners_*`, `locales`, `with_e2e` y `factory_version`. `locales` y `with_e2e` las responde `factory`, no la persona |
| `managed-files.txt` | Archivos que el producto no edita a mano (solo cambian con `copier update`) |
| `template/` | Lo que se copia a cada `<producto>-spec`, incluido su CI `.github/workflows/spec.yml` (sale de `spec.yml.jinja`) |
| `.github/workflows/ci-template.yml` | CI de la plantilla: genera una spec con copier (con y sin `e2e/`, con uno y dos idiomas) y comprueba que pasa `factory check spec`, también con las plantillas de `docs/templates/` copiadas y rellenadas |

## La versión de `factory` en el CI del producto

`spec.yml` llama a `flow-spec.yml@v<factory_version>` de `red-factory`: la versión sale de la respuesta `factory_version`, la misma que va a `product.yaml`. Así, cuando un producto pasa a otra versión de `factory` con `copier update --data factory_version=X.Y.Z`, su CI pasa también al flujo de esa versión.

`spec.yml.jinja` es una plantilla Jinja, y Jinja usa las mismas llaves `{{ }}` que las expresiones `${{ }}` de GitHub Actions. Por eso todo el archivo va entre `{% raw %}` y `{% endraw %}`, salvo la línea `uses:`. Si añades otra línea con `{{ }}` de copier, déjala también fuera del bloque `raw`.

El CI de la plantilla y el de cada producto necesitan la variable `FACTORY_READER_CLIENT_ID` y el secreto `FACTORY_READER_PRIVATE_KEY` de la App `red-factory-reader` (guía F2 de `red-factory`).

Las decisiones de diseño están en [red-factory/docs](https://github.com/RedSock-svc/red-factory/tree/main/docs): doc 12 §3 y la guía de la Fase 1.

## Reglas

- Las skills de IA **no** viven aquí: llegan con `factory skills sync` desde `red-factory`.
- Cada versión publicada es un tag `vX.Y.Z` con su entrada en [CHANGELOG.md](CHANGELOG.md).
- Todo cambio entra por Pull Request.
