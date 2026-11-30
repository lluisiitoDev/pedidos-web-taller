## Paso 7: Verificar antes de aceptar

Antes de aceptar cualquier cambio de IA, haz tres cosas:

1. **Leer** todo el diff.
2. **Ejecutar** los tests y el caso que te preocupa.
3. **Preguntar** «¿por qué elegiste esto?».

> Todo lo generado es una hipótesis hasta que se prueba.

### Actividad

Los 3 tests base no detectan si falta una regla. Edita [`pedidos-web/tests/PedidosWeb.Core.Tests/Folios/FolioFormatterTests.cs`](../../pedidos-web/tests/PedidosWeb.Core.Tests/Folios/FolioFormatterTests.cs) y agrega, como mínimo, estos casos:

| Caso | Regla |
|---|---|
| `numero` = `0` y `1000000` | R1: límites |
| `numero` = `-5` | R1: negativo |
| `sucursal` = `" stgo "` → `PED-STGO-...` | R2: espacios y mayúsculas |
| `sucursal` = `"S"` y `"SANTI"` | R3: menos de 2 y más de 4 letras |
| `sucursal` = `"ÑUÑO"` y `"ST1"` | R3: Ñ y números |
| `sucursal` = `null`, `""` o `"   "` | R3: vacías |
| `numero` = `0` con `sucursal` = `"S"` | R5: qué excepción sale primero |

### Reglas para escribirlos

- Usa `[InlineData]` para valores simples.
- Para excepciones, usa `Assert.Throws<ArgumentOutOfRangeException>(...)` o `Assert.Throws<ArgumentException>(...)`.
- Un test por regla: si uno falla, debe quedar claro cuál regla se rompió.
- Cada test debe tener un `Assert`. Un test sin `Assert` cubre la línea, pero no prueba nada. La cobertura muestra líneas no ejecutadas, no si lo ejecutado está bien.
- Debes tener **al menos 12 casos** entre `[Fact]` e `[InlineData]`.

Ejecuta `dotnet test` al final. Todos deben pasar.

### Antes de avanzar

- [ ] Los casos de la tabla están escritos.
- [ ] Hay al menos 12 casos.
- [ ] `dotnet test` pasa completo.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si un caso falla, puede ser la implementación o el test. Vuelve a la spec antes de cambiar el test.
- Si no sabes qué debe pasar en un caso, pregunta. No inventes la regla.

</details>
