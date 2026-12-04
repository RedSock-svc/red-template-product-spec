---
id: UC-000
name: Nombre del caso de uso
module: modulo
actor: Actor principal
components: []
flag: null
rules: []
requirements: []
contracts: []
trigger: null          # solo si el actor es un rol system: {schedule: "0 3 * * *"} o {event: <contrato>#<Mensaje>}
notifications: []      # claves de notifications: de un texts.yaml que envía este caso de uso
---

## Objetivo

Qué consigue el actor y por qué le importa, en una o dos frases.

## Flujo principal

1. El actor hace…
2. El sistema responde…

## Flujos alternativos y errores

- **Caso de error:** qué ocurre y qué código de error devuelve (con su texto en el `texts.yaml` del módulo).

## Preguntas abiertas

- Borra esta sección cuando no quede ninguna: un caso de uso con preguntas abiertas no está listo para programar.
