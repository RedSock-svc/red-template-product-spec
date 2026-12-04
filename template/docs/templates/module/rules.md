# Reglas de negocio · nombre-del-modulo

Reglas del módulo (doc 11 §2.B de red-factory). Cada regla empieza con `### BR-XXX · <título>`, que es lo que lee `factory check spec`. Los números son únicos en todo el producto y no se reutilizan.

### BR-000 · Título corto de la regla
La condición que debe cumplirse siempre, escrita de forma comprobable y con los nombres de campo de `domain.md` (ej. un pedido solo se confirma si `stock_disponible >= cantidad_solicitada`).
