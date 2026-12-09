#!/usr/bin/env bash
# Las plantillas de caso de uso, interfaz y navegación, rellenadas como lo haría una persona,
# pasan `factory check spec`. Se ejecuta en ci-template.yml después de copiar el módulo y el
# contrato OpenAPI de ejemplo a la spec generada ($SPEC), con un solo idioma.
set -euo pipefail
cd "${SPEC}"
uc=spec/modules/example/use-cases/UC-001-example
mkdir -p "${uc}"
cp docs/templates/use-case/* docs/templates/screens/interface.md "${uc}/"
cp docs/templates/screens/navigation.md spec/modules/example/navigation.md
python3 - "${uc}" <<'PY'
import re
import sys
from pathlib import Path

uc = sys.argv[1]


def edit(path, *pairs):
    p = Path(path)
    text = p.read_text(encoding="utf-8")
    for old, new in pairs:
        assert old in text, f"{old!r} no está en {path}"
        text = text.replace(old, new, 1)
    p.write_text(text, encoding="utf-8")


# Un backend con http que expone la API de ejemplo y una web con ui y device que la consume.
components = """components:
  - name: backend
    kind: api
    repo: demo-backend
    template: red-template-java-spring-modulith
    capabilities: [http, stateful]
    contracts: {exposes: [example-api.v1]}
  - name: web
    kind: web
    repo: demo-web
    template: red-template-web-react
    capabilities: [ui, device]
    contracts: {consumes: [example-api.v1]}"""
product = Path("product.yaml")
text = product.read_text(encoding="utf-8")
product.write_text(re.sub(r"(?m)^components: \[\].*$", components, text), encoding="utf-8")

edit(
    f"{uc}/use-case.md",
    ("id: UC-000", "id: UC-001"),
    ("module: modulo", "module: example"),
    ("components: []", "components: [backend, web]"),
    ("contracts: []", "contracts: [example-api.v1]"),
)
use_case = Path(f"{uc}/use-case.md")
use_case.write_text(
    use_case.read_text(encoding="utf-8").split("## Preguntas abiertas")[0], encoding="utf-8"
)
edit(f"{uc}/acceptance.feature", ("UC-000", "UC-001"))
edit(f"{uc}/interface.md", ("UC-000", "UC-001"))
edit(
    "spec/modules/example/texts.yaml",
    (
        "errors: {}\nui: {}",
        "errors:\n  CODIGO_DE_ERROR: Algo ha fallado.\n"
        "ui:\n  modulo.camera_reason: Para escanear.\n  modulo.camera_denied: Sin cámara.\n",
    ),
)

# Con un caso de uso, la regla architecture exige architecture.md rellenado (FAC-008): sin
# marcas ‹rellenar› y con cada componente en «Componentes y comunicación».
architecture = Path("docs/architecture.md")
text = architecture.read_text(encoding="utf-8")
text = text.replace("‹rellenar: componente: por qué existe›", "**`backend`** y **`web`**: ejemplo.")
header = "| Módulo | Responsabilidad | Dueño de los datos |\n|---|---|---|\n"
text = text.replace(header, header + "| `example` | Ejemplo. | `backend` |\n")
architecture.write_text(re.sub(r"‹rellenar[^›]*›", "Ejemplo.", text), encoding="utf-8")
PY
factory check spec
