## Paso 1: Leer el contrato

Antes de programar, entiende qué pide la regla de negocio.

### Actividad

1. Lee [`taller/01-folio.md`](../../taller/01-folio.md), completo.
2. Abre [`pedidos-web/src/PedidosWeb.Core/Folios/FolioFormatter.cs`](../../pedidos-web/src/PedidosWeb.Core/Folios/FolioFormatter.cs) y la sección «La función del taller» de [`pedidos-web/README.md`](../../pedidos-web/README.md).
3. Lee [`pedidos-web/AGENTS.md`](../../pedidos-web/AGENTS.md): son las reglas que sigue cualquier agente de IA en este repositorio, incluido Claude Code.
4. Recorre las 13 filas de la tabla de ejemplos. Para cada una, di en voz alta qué debe pasar. Si no puedes explicar una fila, pregunta antes de seguir.

### Pregunta de comprensión

> ¿Por qué la regla R3 no acepta la `Ñ`, aunque sea una letra del español?

Pista: el sistema legado guarda el código de sucursal en un campo ASCII de 4 caracteres.

Escribe tu respuesta antes de pasar al siguiente paso.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- La regla R3 dice «sin Ñ, sin tildes, sin números». Pregúntate por qué el legado no puede representar esas letras.
- Si la respuesta sigue sin salirte, revisa la sección «Por qué importa esta función» de `taller/01-folio.md`.

</details>
