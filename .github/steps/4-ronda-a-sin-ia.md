## Paso 4: Ronda A, sin IA

Implementa `FormatearFolio()` a mano, siguiendo tu spec, y mide cuánto te tomó. Es la línea base para comparar con la ronda B.

### Actividad

1. Anota la hora de inicio.
2. Implementa `FormatearFolio()` en `pedidos-web/src/PedidosWeb.Core/Folios/FolioFormatter.cs` siguiendo `spec.md`. Ten en cuenta:
   - Valida `numero` antes que `sucursal` (R5).
   - Quita espacios y pasa a mayúsculas antes de validar la sucursal (R2).
   - Revisa `null` antes de llamar a `ToUpper()`.
   - `1000000` tiene 7 dígitos: R1 debe rechazarlo antes de formatear.
3. Ejecuta `dotnet test`.
4. Anota en `pedidos-web/docs/mapa-sdlc.md` (lo creas en el paso 8), columna **Sin IA**: tiempo en minutos, errores que cometiste y qué corregiste.

> **Límite de 20 minutos.** No es una prueba de velocidad; sirve para comparar con la ronda B.

### Después de la ronda

Descarta tu implementación para empezar la ronda B desde el mismo punto:

```bash
git stash
# o bien
git checkout -- pedidos-web/src
```

Confirma que `dotnet test` vuelve a fallar con `NotImplementedException`.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si un caso con `" stgo "` falla, revisa que el `Trim()` ocurra antes de validar.
- Si `dotnet test` lanza `ArgumentOutOfRangeException` en un caso que debería pasar, revisa R1 (rango 1 a 999999).
- Si ves `double` o `float`, quítalo: el dinero y los números enteros van en `decimal` según `AGENTS.md`.

</details>
