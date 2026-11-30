## Paso 6: Ronda B, con Claude Code, en pasos chicos

Ejecuta `tasks.md` tarea por tarea. Cada tarea sigue el mismo ciclo del pptx:

1. Tests en verde antes de empezar.
2. Cambio chico, unas ~80 líneas.
3. Correr los tests.
4. Commit. Si falla, vuelve atrás.

### Actividad

1. Vuelve a `pedidos-web/` y sal de plan mode. Cambia a modo manual con `Shift+Tab` para que pida permiso antes de cada archivo.
2. Para cada tarea de `tasks.md`:
   - Pídele a Claude Code que haga **solo** esa tarea.
   - Lee el diff completo.
   - Ejecuta `dotnet test`.
   - Pregunta: *«¿Por qué elegiste esto?»*. Si no te convence la respuesta, rechaza el cambio.
3. Anota en `pedidos-web/docs/mapa-sdlc.md`, columna **Con Claude Code**: tiempo, errores que tuviste que corregir y qué tuviste que pedir de nuevo.

### Refactorizar no es corregir

Si una tarea cambia la forma del código (renombrar, extraer método), no debe cambiar el comportamiento. Si corrige un bug o agrega validación, es un cambio de comportamiento y necesita su test.

> Ante un bug: primero el test en rojo, luego el cambio mínimo.

### Antes de avanzar

- [ ] Cada tarea de `tasks.md` tiene su cambio y su verificación.
- [ ] `dotnet test` pasa al final.
- [ ] Anotaste la columna **Con Claude Code** en el mapa.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si Claude Code hace más de lo que pediste en una tarea, rechaza el cambio y repite la instrucción acotada.
- Si los tests fallan después de un cambio, vuelve atrás con `git checkout -- pedidos-web/src` y pide la tarea de nuevo con el error.

</details>
