## Paso 5: Escribir los casos borde

Los 3 tests base no detectan si falta una regla. Ahora agregas los casos que faltan.

### Actividad

Edita [`pedidos-web/tests/PedidosWeb.Core.Tests/Folios/FolioFormatterTests.cs`](../../pedidos-web/tests/PedidosWeb.Core.Tests/Folios/FolioFormatterTests.cs) y agrega, como mínimo, estos casos:

| Caso | Por qué |
|---|---|
| `numero` = `0` y `1000000` | Límites de R1 |
| `numero` = `-5` | Número negativo |
| `sucursal` = `" stgo "` → `PED-STGO-...` | R2: espacios y mayúsculas |
| `sucursal` = `"S"` y `"SANTI"` | R3: menos de 2 y más de 4 letras |
| `sucursal` = `"ÑUÑO"` y `"ST1"` | R3: Ñ y números |
| `sucursal` = `null`, `""` o `"   "` | R3: vacías |
| `numero` = `0` con `sucursal` = `"S"` | R5: qué excepción sale primero |

### Reglas para escribirlos

- Usa `[InlineData]` para los casos con valores simples.
- Para las excepciones, usa `Assert.Throws<ArgumentOutOfRangeException>(...)` o `Assert.Throws<ArgumentException>(...)`.
- Un test por regla: si uno falla, debe quedar claro cuál regla se rompió.
- Cada test debe tener un `Assert`. Un test sin `Assert` cubre la línea, pero no prueba nada.
- Debes tener **al menos 12 casos** entre `[Fact]` e `[InlineData]`.

Ejecuta `dotnet test` cuando termines. Todos deben pasar.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Un caso que falla puede significar que la implementación está mal o que el test espera algo distinto de la regla. Vuelve al contrato antes de cambiar el test.
- Si no sabes qué debe pasar en un caso, pregunta. No inventes la regla.

</details>
