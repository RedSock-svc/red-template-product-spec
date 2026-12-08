# Interfaz · UC-000 Nombre del caso de uso

Cópialo a la carpeta del caso de uso si toca algún componente con la capacidad `ui` (doc 11 §2.I de red-factory). Una sección por pantalla, y cada pantalla está también en el `navigation.md` de su módulo. Los textos se citan por su clave entre comillas invertidas y existen en algún `texts.yaml`.

- **Título:** `## Pantalla: <Nombre>`. Si el mismo nombre existe en varios componentes, añade el componente entre paréntesis: `## Pantalla: Carrito (mobile)`.
- **Estados:** `Error` y `Éxito` siempre; `Sin conexión` si el componente tiene `offline`; `Cargando` y `Vacío` solo si tienen algo que decir. No hay otros.
- **Permisos:** solo si el componente tiene `device`. `Permiso` es uno de `camera`, `location`, `notifications`, `biometrics`, `microphone`, `contacts`, `storage` o `bluetooth`, sin repetir. Si no pide ninguno, borra la tabla.

## Pantalla: Nombre de la pantalla

Diseño: imagen en `images/` o enlace a la versión congelada.

| Estado | Qué ve el usuario |
|---|---|
| Cargando | Qué se ve mientras llegan los datos |
| Error | El texto de `errors.CODIGO_DE_ERROR` y qué puede hacer el usuario |
| Éxito | Qué se ve al terminar y a qué pantalla lleva |

| Permiso | Para qué | Si lo deniega |
|---|---|---|
| camera | `ui.modulo.camera_reason` | `ui.modulo.camera_denied` |
