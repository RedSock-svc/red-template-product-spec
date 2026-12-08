# Navegación

Cópialo a `spec/modules/<modulo>/navigation.md` cuando el módulo tenga su primera pantalla (doc 11 §2.J de red-factory). Una fila por pantalla del módulo:

- **Pantalla y Componente:** el par es único en todo el producto, y el componente tiene la capacidad `ui`.
- **Tipo:** `screen`, `modal` o `tab`.
- **Ruta:** opcional (`—`); si se escribe, es única dentro de su componente.
- **Roles:** quién puede verla: ids de `spec/roles.yaml`, o solo `anonymous`.
- **Lleva a:** pantallas del mismo componente, de este o de otro módulo, separadas por comas, o `—`.

| Pantalla | Componente | Tipo | Ruta | Roles | Lleva a |
|---|---|---|---|---|---|
| Nombre de la pantalla | web | screen | /ruta | customer | — |
