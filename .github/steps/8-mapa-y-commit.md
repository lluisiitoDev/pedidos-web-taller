## Paso 8: Mapa del SDLC y commit

Cierra la unidad con tu mapa de uso de IA en el ciclo de vida del software, y con un commit que leíste completo.

### Actividad

1. Lee el caso de Valentina y TurnoVet en [`taller/caso-scrum-y-sdd.pdf`](../../taller/caso-scrum-y-sdd.pdf). Es el modelo para tu mapa.
2. Copia `pedidos-web/docs/plantilla-mapa-sdlc.md` como `pedidos-web/docs/mapa-sdlc.md`.
3. Completa **autor** y **fecha**.
4. Llena las seis etapas de la tabla con contenido específico, no genérico:
   - **Se delega a Claude:** qué tarea concreta.
   - **Artefacto versionado:** qué queda en el repo (spec, plan, tests, PR, documentación).
   - **Revisa una persona:** quién y qué revisa.
   - **Riesgo:** qué puede salir mal.
   - **Evento Scrum:** dónde ocurre.
5. Completa las columnas **Sin IA** y **Con Claude Code** de la evidencia.
6. Revisa el diff completo:

   ```bash
   git diff
   ```

   Pregúntate: ¿cumple cada regla de R1 a R5?, ¿hay cambios que no pediste?
7. Haz el commit y el push tú mismo:

   ```bash
   git add pedidos-web
   git commit -m "feat: FormatearFolio con spec, plan y tests de casos borde (U1)"
   git push
   ```

### Antes de dar por terminado

- [ ] `FormatearFolio` ya no lanza `NotImplementedException`.
- [ ] Existen `intent.md`, `spec.md`, `plan.md` y `tasks.md` en `docs/specs/folio/`.
- [ ] `dotnet test` pasa completo.
- [ ] Las evidencias de ronda A y B están completas en `docs/mapa-sdlc.md`.
- [ ] Leíste el diff antes del commit.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si el verificador marca el mapa como incompleto, revisa que cada fila tenga las cinco columnas llenas y que aparezcan **Autor** y **Fecha**.
- Si no sabes qué poner en «Riesgo», piensa en qué pasaría si el código de Claude estuviera mal y nadie lo revisara.

</details>
