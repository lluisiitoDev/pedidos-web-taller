## Paso 2: AGENTS.md, la memoria del proyecto

`AGENTS.md` contiene los comandos, las convenciones y las reglas que todo agente debe seguir. Es el estándar abierto que leen los agentes.

### Trampa frecuente

**No ejecutes `/init`.** Crea `CLAUDE.md` y Claude Code deja de leer `AGENTS.md`. Si existe `CLAUDE.md`, `AGENTS.md` pasa a ser solo un respaldo.

### :keyboard: Actividad: agrega las reglas de spec-first

1. Lee `pedidos-web/AGENTS.md` completo. Ya trae los comandos y las reglas del equipo. No debe contener secretos.
2. Pregunta a Claude Code, en plan mode: *«¿Cuáles son las reglas de este proyecto?»*. La respuesta debe citar `AGENTS.md`.
3. **Edítalo tú, a mano.** Las reglas del equipo prohíben que un agente modifique `AGENTS.md`. Agrega una sección «Flujo spec-first» que diga, con tus palabras:
   - Las specs viven en `pedidos-web/docs/specs/folio/`.
   - El orden es `intent.md` → `spec.md` → `plan.md` → `tasks.md`.
   - Sin spec aprobada no hay código. Sin leer el diff no hay commit.
   - Cada tarea es un paso chico, de unas ~80 líneas.
4. Haz commit y push **a la rama `mi-folio`**:

   ```bash
   git add pedidos-web/AGENTS.md
   git commit -m "docs: reglas de flujo spec-first en AGENTS.md"
   git push
   ```

Reviso que `AGENTS.md` mencione `docs/specs`, que siga con los comandos de `dotnet`, que no exista `CLAUDE.md` y que no haya archivos `.env`.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si ejecutaste `/init`, borra el `CLAUDE.md` que creó y vuelve a hacer push.
- La ruta `docs/specs` debe aparecer escrita en `AGENTS.md`.

</details>
