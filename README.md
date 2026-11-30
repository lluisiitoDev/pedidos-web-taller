# Taller interactivo · Pedidos Web

Taller de la **Unidad 1** del curso *Desarrollando con IA* (Vela LATAM). Implementas una regla de negocio real, el folio, a mano y con Claude Code.

> Todo el contenido es ficticio y tiene fines educativos.

**[Usar esta plantilla →](https://github.com/lluisiitoDev/pedidos-web-taller/generate)**

## Empezar

1. Pulsa **Use this template** y crea tu repositorio.
2. Clónalo y abre `pedidos-web/PedidosWeb.sln` en Rider.
3. Ejecuta, desde `pedidos-web`:

   ```bash
   dotnet build
   dotnet test
   ```

   Es normal que los 3 tests de `FolioFormatterTests` fallen con `NotImplementedException`: la función todavía no existe.

Necesitas Git, el [SDK de .NET 10](https://dotnet.microsoft.com/download/dotnet/10.0) y Claude Code 2.1.277 o superior.

## Mapa del taller

| # | Módulo | Entregable |
|---|---|---|
| 01 | [La regla del folio](taller/01-folio.md) | `pedidos-web/src/.../FolioFormatter.cs` y tests |
| 02 | [Mi mapa del SDLC](taller/02-mapa-sdlc.md) | `pedidos-web/docs/mapa-sdlc.md` |

## Reglas

- Tú decides; la IA propone. Revisa cada cambio antes de aceptarlo.
- Nada de secretos en el repositorio.
- El commit y el push los haces tú, después de leer el diff.
- Si una regla no está escrita, pregunta. No la inventes.
