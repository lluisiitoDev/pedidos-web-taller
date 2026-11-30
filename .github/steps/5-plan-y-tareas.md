## Paso 5: Plan y tareas, en plan mode

Antes de que Claude Code escriba código, planifica. El plan se hace en **plan mode, sin tocar archivos**.

```
plan.md   → Cómo. Se hace en plan mode, sin tocar archivos.
tasks.md  → Pasos chicos y revisables (cada uno de unas ~80 líneas).
```

### Actividad

1. Abre Claude Code en plan mode:

   ```bash
   claude --permission-mode plan
   ```

2. Pídele un plan para implementar la spec de `docs/specs/folio/spec.md`. Pídele que cite `AGENTS.md` y que no edite archivos.
3. **Lee el plan.** Si aparece algo que no está en la spec, por ejemplo un formato distinto o una regla inventada, dile que se detenga y pregunte.
4. Guarda el plan aprobado en `pedidos-web/docs/specs/folio/plan.md`.
5. Pídele que lo divida en `pedidos-web/docs/specs/folio/tasks.md`, con pasos chicos. Cada tarea debe tener:
   - Qué cambia y en qué archivo.
   - Qué test la verifica.
   - Cuándo termina (por ejemplo, «`dotnet test` en verde»).
6. Aprueba `tasks.md` antes de editar nada.

> Regla del pptx: si no lo puedes revisar en 5 minutos, el paso es demasiado grande.

### Antes de avanzar

- [ ] `plan.md` y `tasks.md` existen en `pedidos-web/docs/specs/folio/`.
- [ ] Cada tarea tiene un test que la verifica.
- [ ] Aprobaste el plan antes de cambiar el modo a manual.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si el plan propone algo que no está en la spec, no lo aceptes. Vuelve al paso 3 y agrega el criterio si corresponde, o descarta la idea.
- Si `tasks.md` tiene tareas que no caben en 5 minutos de revisión, pídele que las divida.

</details>
