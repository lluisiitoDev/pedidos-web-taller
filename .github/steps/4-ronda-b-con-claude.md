## Paso 4: Ronda B, con Claude Code

Vuelve al punto de partida y repite la implementación con Claude Code en plan mode.

### Actividad

1. Descarta tu implementación de la ronda A:

   ```bash
   git stash
   # o bien
   git checkout -- pedidos-web/src
   ```

   Confirma que `dotnet test` vuelve a fallar con `NotImplementedException`.

2. Abre una terminal dentro de `pedidos-web/` y arranca en plan mode:

   ```bash
   claude --permission-mode plan
   ```

3. Pregunta primero: *«¿Cuáles son las reglas de este proyecto?»*. La respuesta debe citar `AGENTS.md`. Si no lo hace, corrígelo.
4. Pídele un plan para implementar `FormatearFolio()`. En plan mode no edita archivos.
5. **Lee el plan.** Si aparece algo que no está en el README, por ejemplo un formato distinto o una regla inventada, dile que se detenga y pregunte.
6. Aprueba el plan. Cambia a modo manual con `Shift+Tab` para que pida permiso antes de cada archivo.
7. Ejecuta `dotnet test` y anota en `docs/mapa-sdlc.md`, columna **Con Claude Code**: tiempo, errores que tuviste que corregir y qué tuviste que pedir de nuevo.

### Regla del taller

Tú decides y la IA propone. Revisa cada cambio antes de aceptarlo.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si Claude Code no cita `AGENTS.md`, revisa que estés dentro de `pedidos-web/`, la carpeta donde está ese archivo.
- Si Claude Code propone un formato que no está en el contrato, no lo aceptes: pídele que se detenga y pregunte.

</details>
