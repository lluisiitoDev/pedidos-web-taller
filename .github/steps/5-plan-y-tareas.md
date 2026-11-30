## Paso 5: Plan y tareas, en plan mode

Ahora vuelves al punto de partida y planificas con Claude Code **antes** de que escriba código. Es el mismo proyecto y la misma rama: solo restauras el código.

```
plan.md   → Cómo. Se hace en plan mode, sin tocar archivos.
tasks.md  → Pasos chicos y revisables (unas ~80 líneas cada uno).
```

### :keyboard: Actividad

1. **Vuelve al punto de partida.** Restaura el código de la función desde `main` (tu ronda A queda en el historial) y haz commit:

   ```bash
   git checkout main -- pedidos-web/src
   git commit -m "chore: volver al punto de partida para la ronda B"
   ```

2. Abre Claude Code en plan mode y pídele un plan para implementar la spec de `pedidos-web/docs/specs/folio/spec.md`. Pídele que cite `AGENTS.md` y que **no edite archivos**.
3. **Lee el plan.** Si aparece algo que no está en la spec, por ejemplo un formato distinto o una regla inventada, dile que se detenga y pregunte.
4. Guarda el plan aprobado en `pedidos-web/docs/specs/folio/plan.md`.
5. Pídele que lo divida en `pedidos-web/docs/specs/folio/tasks.md` como **checklist**, con al menos 3 tareas:

   ```
   - [ ] Tarea 1: qué cambia y en qué archivo. Test que la verifica.
   - [ ] Tarea 2: ...
   ```

6. Aprueba `tasks.md` antes de editar nada. Haz commit y push a `mi-folio`.

> Si no puedes revisar una tarea en 5 minutos, es demasiado grande.

Reviso que `FormatearFolio` vuelva a lanzar `NotImplementedException`, que existan `plan.md` y `tasks.md` con al menos 3 tareas pendientes (`- [ ]`) y que tu evidencia de la ronda A siga en el mapa.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si `git checkout main -- pedidos-web/src` no encuentra `main`, haz `git fetch origin main` primero.
- Si el plan propone algo que no está en la spec, vuelve al paso 3 y corrige la spec, o descarta la idea.

</details>
