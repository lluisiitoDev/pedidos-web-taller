## Paso 4: Ronda A, sin IA

Implementa `FormatearFolio()` a mano, siguiendo **tu spec**, y mide cuánto te tomó. Es la línea base para comparar con la ronda B.

### :keyboard: Actividad

1. Anota la hora de inicio. **Límite: 20 minutos.** No es una carrera; sirve para comparar.
2. Implementa `FormatearFolio()` en `pedidos-web/src/PedidosWeb.Core/Folios/FolioFormatter.cs`. Ten en cuenta:
   - Valida `numero` antes que `sucursal` (R5).
   - Quita espacios y pasa a mayúsculas antes de validar la sucursal (R2).
   - Revisa `null` antes de llamar a `ToUpper()`.
   - `1000000` tiene 7 dígitos: R1 debe rechazarlo antes de formatear.
3. Ejecuta `dotnet test`. Los 3 tests base deben pasar.
4. Copia `pedidos-web/docs/plantilla-mapa-sdlc.md` como `pedidos-web/docs/mapa-sdlc.md` y llena, en la sección de evidencia, la columna **Sin IA**: tiempo en minutos (solo el número), errores que cometiste y qué tuviste que corregir.
5. Haz commit y push a `mi-folio`.

Reviso que `FormatearFolio` ya no lance `NotImplementedException`, que `dotnet test` pase y que la columna **Sin IA** esté completa.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si `" stgo "` falla, revisa que el `Trim()` ocurra antes de validar.
- Si un caso válido lanza `ArgumentOutOfRangeException`, revisa el rango de R1 (1 a 999999).
- El tiempo va como número, por ejemplo `18`, no como «18 minutos».

</details>
