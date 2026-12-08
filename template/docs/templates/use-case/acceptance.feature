# language: es
Característica: UC-000 Nombre del caso de uso

  # Cada escenario lleva la etiqueta del componente que lo verifica (@backend, @web…)
  # o @e2e para el flujo completo, y puede llevar además etiquetas libres (@smoke…).
  # Cada componente del caso de uso tiene al menos un escenario con su etiqueta: @e2e no
  # cuenta. Un escenario de camino feliz y uno por cada error.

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

  @web
  Escenario: el cliente ve el resultado en pantalla
    Dado un contexto inicial
    Cuando el cliente hace algo en la pantalla
    Entonces ve el resultado esperado
