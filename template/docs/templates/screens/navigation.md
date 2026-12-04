# Navegación

Cópialo a `spec/modules/<modulo>/navigation.md` cuando el módulo tenga su primera pantalla (doc 11 §2.J de red-factory). Una fila por pantalla del módulo:

- **Pantalla:** nombre único en todo el producto.
- **Ruta:** única dentro de su componente (`web` o `mobile`).
- **Roles:** quién puede verla: ids de `spec/roles.yaml`, o `anonymous`.
- **Lleva a:** pantallas de este o de otro módulo, separadas por comas, o `—`.

| Pantalla | Componente | Ruta | Roles | Lleva a |
|---|---|---|---|---|
| Nombre de la pantalla | web | /ruta | customer | — |
