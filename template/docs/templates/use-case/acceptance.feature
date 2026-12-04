# language: es
Característica: UC-000 Nombre del caso de uso

  # Cada escenario lleva la etiqueta del componente que lo verifica (@backend, @web…)
  # o @e2e para el flujo completo. Un escenario de camino feliz y uno por cada error.

  @componente
  Escenario: camino feliz
    Dado un contexto inicial
    Cuando el actor hace algo
    Entonces ocurre el resultado esperado

  @componente
  Escenario: error esperado
    Dado un contexto que provoca el error
    Cuando el actor hace algo
    Entonces la operación se rechaza con el error CODIGO_DE_ERROR
