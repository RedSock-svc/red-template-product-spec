# Dominio · nombre-del-modulo

Entidades del módulo (doc 11 §2.A y §2.H de red-factory). Toda la carpeta `docs/templates/module/` se copia a `spec/modules/<modulo>/` al crear un módulo.

## Entidad: Ejemplo

Cada campo lleva su clase de dato: `public`, `internal`, `personal` o `sensitive`. Ante la duda, la más protegida.

| Campo | Tipo | Clase | Notas |
|---|---|---|---|
| id | UUID | internal | Identificador técnico |
| email | string | personal | Cuánto tiempo se guarda y cómo se borra |
| estado | enum | internal | Uno de los estados de abajo |

### Estados

Solo si la entidad tiene ciclo de vida: si no lo tiene, borra esta sección y la de transiciones. Los estados van en MAYÚSCULAS_CON_GUIONES_BAJOS.

| Estado | Descripción |
|---|---|
| BORRADOR | Qué significa estar en este estado |
| CONFIRMADO | Qué significa estar en este estado |

### Transiciones

Cada cambio de estado permitido. `—` en `Desde` es la creación; lo que no está aquí no se puede hacer. `Emite` dice qué evento publica (`<contrato>#<Mensaje>` de un AsyncAPI) o `—`; si el producto no usa eventos, puedes borrar la columna.

| Desde | Hasta | Cuándo | Reglas | Emite |
|---|---|---|---|---|
| — | BORRADOR | Qué acción crea la entidad | — | — |
| BORRADOR | CONFIRMADO | Qué acción provoca el cambio | BR-000 | — |
