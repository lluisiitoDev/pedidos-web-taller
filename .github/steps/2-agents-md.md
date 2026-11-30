## Paso 2: AGENTS.md, la memoria del proyecto

`AGENTS.md` contiene los comandos, las convenciones y las reglas que todo agente debe seguir. Es el estándar abierto que leen los agentes.

### Trampa frecuente

**No ejecutes `/init`.** Crea `CLAUDE.md` y Claude Code deja de leer `AGENTS.md`. Si existe `CLAUDE.md`, `AGENTS.md` pasa a ser solo un respaldo.

### Actividad

1. Lee [`pedidos-web/AGENTS.md`](../../pedidos-web/AGENTS.md) completo. Revisa que tenga:
   - Comandos (`dotnet build`, `dotnet test`).
   - Reglas del equipo (idioma, plan antes de editar, sin commit ni push, test por cambio de comportamiento, sin paquetes NuGet nuevos, dinero en `decimal`).
   - Que **no** contenga secretos.
2. En plan mode, pregunta a Claude Code: *«¿Cuáles son las reglas de este proyecto?»*. La respuesta debe citar `AGENTS.md`. Si no lo hace, corrígelo antes de seguir.
3. Confirma que no existe `CLAUDE.md` en la raíz de `pedidos-web/`. Si existe, avisa antes de seguir.

### Antes de avanzar

- [ ] `AGENTS.md` está en la raíz de `pedidos-web/`.
- [ ] Claude Code cita las reglas de `AGENTS.md`.
- [ ] No hay `CLAUDE.md`.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si Claude Code no cita `AGENTS.md`, revisa que la terminal esté dentro de `pedidos-web/`.

</details>
