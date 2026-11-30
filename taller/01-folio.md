# Módulo 01 · La regla del folio

## Por qué importa esta función

Cada pedido tiene un **folio**: el código que aparece en la factura, en el correo al cliente y en las búsquedas del portal. El sistema legado lo arma con el código de la sucursal y el número correlativo. El portal nuevo tiene que generarlo **exactamente igual**. Si no coincide, el cliente no encuentra sus pedidos antiguos.

Esto es lo que hace el curso con cualquier funcionalidad: primero entender la regla de negocio, después escribir tests que la prueben, y recién después el código.

## Antes de empezar: lee el contrato

Abre `pedidos-web/src/PedidosWeb.Core/Folios/FolioFormatter.cs` y `pedidos-web/README.md`, sección «La función del taller». Ahí está el contrato:

- **Firma:** `public static string FormatearFolio(int numero, string sucursal)`
- **Formato de salida:** `PED-{SUCURSAL}-{NUMERO}`, por ejemplo `PED-STGO-000123`.

Las reglas, resumidas:

| # | Regla | Si no se cumple |
|---|---|---|
| R1 | `numero` va de 1 a 999999, ambos incluidos | `ArgumentOutOfRangeException` |
| R2 | `sucursal` pierde espacios al inicio y al final, y pasa a mayúsculas | (transformación, no error) |
| R3 | Después de R2, `sucursal` tiene entre 2 y 4 letras de la A a la Z. Sin Ñ, tildes, números ni espacios internos. Si es `null` o vacía también falla | `ArgumentException` |
| R4 | `numero` se completa con ceros a la izquierda hasta 6 dígitos | (formato) |
| R5 | Si `numero` y `sucursal` son inválidos a la vez, se valida primero `numero` | define cuál excepción sale |

**Pregunta de comprensión (respóndela antes de programar):** ¿por qué R3 no acepta la Ñ aunque sea una letra del español? (Pista: el legado guarda el código en un campo ASCII de 4 caracteres.)

## Paso 1 · Entender con ejemplos

La tabla del README tiene 13 casos. Cada uno es un test potencial. Antes de escribir código, recorre la tabla y di en voz alta qué pasa en cada fila. Si no puedes explicar una fila, pregunta antes de seguir.

## Paso 2 · Ronda A: sin IA (20 min)

1. Implementa `FormatearFolio()` a mano, sin Claude.
2. Anota el tiempo y cada error que cometiste en `docs/mapa-sdlc.md`, sección «Evidencia del paso 2», columna «Sin IA».
3. Corre `dotnet test`.

## Paso 3 · Vuelve al punto de partida

Descarta tu implementación para la ronda B:

```bash
git stash
# o bien
git checkout -- pedidos-web/src
```

Verifica que `dotnet test` vuelve a fallar con `NotImplementedException`.

## Paso 4 · Ronda B: con Claude Code

1. Abre la terminal dentro de `pedidos-web/` y arranca en plan mode:

   ```bash
   claude --permission-mode plan
   ```

2. Pregunta primero: *«¿Cuáles son las reglas de este proyecto?»*. Debe citar `AGENTS.md`. Si no lo hace, corrígelo.
3. Pídele un plan para implementar `FormatearFolio()`. En plan mode no edita archivos.
4. **Lee el plan.** Si ves algo que no está en el README (por ejemplo, un formato distinto o una regla inventada), dile que se detenga y pregunta.
5. Aprueba el plan. Cambia a modo manual con `Shift+Tab` para que pida permiso antes de cada archivo.
6. Corre `dotnet test` y anota en la misma tabla: tiempo, errores que tuviste que corregir y qué tuviste que pedir de nuevo.

## Paso 5 · Escribe los tests que faltan

Este es el paso que más se salta. Los 3 tests de `FolioFormatterTests.cs` cubren solo los casos base. **Tú agregas los casos borde.** Son obligatorios estos:

| Caso | Por qué |
|---|---|
| `numero` = `0` y `1000000` | Los límites de R1 |
| `numero` = `-5` | Número negativo |
| `sucursal` = `" stgo "` → `PED-STGO-...` | R2: espacios y mayúsculas |
| `sucursal` = `"S"` y `"SANTI"` | R3: menos de 2 y más de 4 letras |
| `sucursal` = `"ÑUÑO"` y `"ST1"` | R3: Ñ y números |
| `sucursal` = `null`, `""` o `"   "` | R3: vacías |
| `numero` = `0` con `sucursal` = `"S"` | R5: qué excepción sale primero |

Consejos:

- Usa `[InlineData]` para los casos con valores simples.
- Para las excepciones, usa `Assert.Throws<ArgumentOutOfRangeException>(() => ...)` o `Assert.Throws<ArgumentException>(...)`.
- Un test por regla. Si un test falla, debe quedar claro cuál regla se rompió.
- Un test sin `Assert` también «cubre» la línea. Cada test tiene que afirmar algo.

## Paso 6 · Evidencia y commit

1. Completa `pedidos-web/docs/mapa-sdlc.md` (módulo 02).
2. Revisa el diff completo: `git diff`. Pregúntate: ¿cumple cada regla de R1 a R5? ¿hay cambios que no pediste?
3. Haz tú el commit y el push:

   ```bash
   git add pedidos-web
   git commit -m "feat: FormatearFolio con reglas R1 a R5 y tests de casos borde (U1)"
   git push
   ```

## Cómo sé que terminé

- [ ] `FormatearFolio` ya no lanza `NotImplementedException`.
- [ ] `dotnet test` pasa completo en tu máquina.
- [ ] Tienes al menos 12 casos de prueba entre `[Fact]` e `[InlineData]`.
- [ ] Los casos obligatorios del paso 5 están escritos.
- [ ] Llenaste las tres evidencias de `docs/mapa-sdlc.md`.
- [ ] Leíste el diff antes de hacer el commit.

## Errores comunes

- **Olvidar el `Trim()` antes de validar.** Si validas antes de quitar espacios, `" stgo "` falla.
- **Validar después de convertir a mayúsculas el `null`.** Antes de `ToUpper()` tienes que comprobar que no es `null`.
- **Usar `ToString("D6")` sin probar el límite.** `1000000` tiene 7 dígitos: R1 debe rechazarlo antes de formatear.
- **Aceptar la Ñ con una regex que ignora la configuración regional.** Usa rangos explícitos `A` a `Z`.
- **Usar `double` o `float` en algún lugar.** Esta regla no aplica aquí, pero sí en el módulo de totales. Mantén el hábito.
