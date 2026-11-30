## Paso 3: Ronda A, sin IA

Implementa `FormatearFolio()` a mano, sin Claude Code, y mide cuánto te tomó.

### Actividad

1. Anota la hora de inicio.
2. Implementa `FormatearFolio()` en `pedidos-web/src/PedidosWeb.Core/Folios/FolioFormatter.cs` siguiendo las reglas R1 a R5. Ten en cuenta:
   - Valida `numero` antes que `sucursal` (R5).
   - Quita espacios y pasa a mayúsculas antes de validar la sucursal (R2).
   - Revisa `null` antes de llamar a `ToUpper()`.
   - `1000000` tiene 7 dígitos: R1 debe rechazarlo antes de formatear.
3. Ejecuta `dotnet test`.
4. Anota en la sección «Evidencia» de `docs/mapa-sdlc.md`, columna **Sin IA**: tiempo en minutos, errores que cometiste y qué corregiste.

> **Límite de 20 minutos.** No es una prueba de velocidad; sirve para comparar con la ronda B.

Cuando termines, no hagas commit todavía: el paso 4 empieza desde el estado inicial. Para volver atrás, usa `git stash` o `git checkout -- pedidos-web/src`.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si `dotnet test` falla con `ArgumentOutOfRangeException` en un caso que debería pasar, revisa R1 (rango 1 a 999999).
- Si `" stgo "` falla, revisa que el `Trim()` ocurra antes de validar.
- Si ves `double` o `float` en tu código, quítalo. Esta regla no aplica aquí, pero el equipo quiere el hábito.

</details>
