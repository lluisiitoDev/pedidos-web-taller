## Paso 6: Ronda B, con Claude Code, en pasos chicos

Ejecuta `tasks.md` tarea por tarea. Cada tarea sigue el ciclo de la capacitación:

1. Tests en verde antes de empezar.
2. Cambio chico, unas ~80 líneas.
3. Correr los tests.
4. Commit. Si falla, vuelve atrás.

### :keyboard: Actividad

1. Anota la hora de inicio y trabaja con Claude Code. Cambia a modo manual con `Shift+Tab` para que pida permiso antes de cada archivo.
2. Para cada tarea de `tasks.md`:
   - Pídele que haga **solo** esa tarea.
   - Lee el diff completo.
   - Ejecuta `dotnet test`.
   - Pregúntale: *«¿Por qué elegiste esto?»*. Si no te convence, rechaza el cambio.
   - Marca la tarea como hecha en `tasks.md` (`- [x]`) y haz commit.
3. Cuando termines, llena en `pedidos-web/docs/mapa-sdlc.md` la columna **Con Claude Code**: tiempo (solo el número), errores y qué tuviste que corregir o pedir de nuevo.
4. Haz push a `mi-folio`.

### Refactorizar no es corregir

Refactorizar cambia la forma, no el comportamiento. Si una tarea corrige un bug o agrega una validación, cambia el comportamiento y necesita su test. Ante un bug: primero el test en rojo, luego el cambio mínimo.

Reviso que `FormatearFolio` esté implementada, que `dotnet test` pase, que todas las tareas estén marcadas (`- [x]`, ninguna `- [ ]`) y que la columna **Con Claude Code** esté completa.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si Claude Code hace más de lo que pediste, rechaza el cambio y repite la instrucción acotada.
- Si los tests fallan después de un cambio, vuelve atrás con `git restore pedidos-web/src` y pide la tarea otra vez con el error.

</details>
