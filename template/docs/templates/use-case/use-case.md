---
id: UC-000
name: Nombre del caso de uso
module: modulo
actors:                # quién o qué lo inicia; al menos uno, sin repetidos
  - role: customer     # una persona: el id de un rol de spec/roles.yaml
  # - schedule: "0 3 * * *"                 # un horario (cron de 5 campos)
  #   timezone: Europe/Madrid               # zona IANA; UTC por defecto
  # - event: <contrato>#<Mensaje>           # un evento que consume alguno de los components
  # - webhook: <sistema>/<contrato>#<Mensaje>   # el aviso de un external de tipo system
components: []         # nombres de product.yaml; sus capacidades dicen qué piezas hacen falta
flag: null
rules: []
requirements: []
contracts: []
publishes: []          # eventos que emite (<contrato>#<Mensaje>) aunque no cambie ningún estado
notifications: []      # claves de notifications: de un texts.yaml que envía este caso de uso
status: active         # active | deprecated (con replaced_by: UC-XXX si otro lo sustituye)
---

## Objetivo

Qué consigue quien lo inicia y por qué le importa, en una o dos frases.

## Flujo principal

1. El cliente hace…
2. El sistema responde…

## Flujos alternativos y errores

- **Caso de error:** qué ocurre y qué código de error devuelve (con su texto en el `texts.yaml` del módulo).

## Preguntas abiertas

- Borra esta sección cuando no quede ninguna: un caso de uso con preguntas abiertas no está listo para programar.
