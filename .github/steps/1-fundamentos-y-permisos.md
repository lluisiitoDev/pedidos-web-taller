## Paso 1: Fundamentos y permisos

Antes de usar la IA en el proyecto, entiende qué es y qué puede tocar.

### Ideas clave

- **El LLM es un motor probabilístico con memoria limitada.** Solo ve lo que cabe en su contexto y puede inventar APIs con seguridad. Lo no verificado es una hipótesis.
- **Asistente vs. agente.** El asistente responde con lo que le pegas. El agente lee el repositorio, edita, ejecuta y verifica en un ciclo.
- **Una instrucción no es un control.** En el caso de Replit/SaaStr (jul-2025), el agente borró la base de datos de producción pese a la orden explícita de no tocarla. Lo crítico se bloquea con permisos y sandbox, no con un prompt.

### Actividad

1. Abre una terminal en `pedidos-web/` y confirma el punto de partida:

   ```bash
   dotnet build
   dotnet test
   ```

   Los **3 tests** de `FolioFormatterTests` deben fallar con `System.NotImplementedException`.

2. Inicia Claude Code en **plan mode**, que es solo lectura:

   ```bash
   claude --permission-mode plan
   ```

3. Pídele que describa el proyecto sin tocar archivos. Ejemplo: *«Resume qué hace este proyecto y dónde está la función FormatearFolio»*.
4. Practica los comandos de contexto: `/context` muestra cuánto espacio ocupa la conversación, `/compact` la resume y `/clear` la vacía.

> **Regla de este taller:** un solo proyecto, el mismo repositorio, sin clones por paso. Los pasos cambian el estado de este proyecto, y para volver atrás usas `git stash` o `git checkout`.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si `dotnet test` pasa, alguien ya implementó `FormatearFolio()`. Revisa `pedidos-web/src/PedidosWeb.Core/Folios/FolioFormatter.cs`.
- Si `claude` no inicia, revisa que tengas Claude Code 2.1.277 o superior.

</details>
