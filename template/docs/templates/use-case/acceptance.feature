# language: es
Característica: UC-000 Nombre del caso de uso

  # Cada escenario lleva la etiqueta del componente que lo verifica (@backend, @web…)
  # o @e2e para el flujo completo, y puede llevar además etiquetas libres (@smoke…).
  # Cada componente del caso de uso tiene al menos un escenario con su etiqueta: @e2e no
  # cuenta. Un escenario de camino feliz y uno por cada error: cada código de x-error-codes
  # de los contratos aparece, con su nombre exacto, en algún escenario. Si el caso de uso usa
  # una operación protegida (x-roles sin anonymous), al menos un escenario @access-denied
  # (NFR-BASE-003).

  @backend
  Escenario: camino feliz
    Dado un contexto inicial
    Cuando el cliente hace algo
    Entonces ocurre el resultado esperado

  @backend
  Escenario: error esperado
    Dado un contexto que provoca el error
    Cuando el cliente hace algo
    Entonces la operación se rechaza con el error CODIGO_DE_ERROR

  @backend @access-denied
  Escenario: acceso denegado
    Dado un contexto inicial
    Cuando alguien sin identificar o con un rol sin permiso hace algo
    Entonces se le deniega el acceso y no cambia nada

  @web
  Escenario: el cliente ve el resultado en pantalla
    Dado un contexto inicial
    Cuando el cliente hace algo en la pantalla
    Entonces ve el resultado esperado
