# Taller interactivo · Pedidos Web

Taller guiado con el **caso hilo** del curso *Desarrollando con IA* (Vela LATAM). Trabajas sobre el mismo repositorio `pedidos-web` que se construye a lo largo del curso, con cada paso explicado y verificado por GitHub Actions.

> Todo el contenido es ficticio y tiene fines educativos.

## Qué es Pedidos Web

La distribuidora usa desde hace 18 años **Pedidos Legado**, un sistema de escritorio en Delphi con DBISAM. Pedidos Web es su modernización en .NET. Cada unidad del curso agrega una pieza: primero una regla de negocio (el folio), luego la API, el módulo de totales migrado, y así hasta el pipeline de CI.

Este taller cubre la **Unidad 1**: implementar una regla de negocio real con dos formas de trabajo (a mano y con Claude Code) y dejar evidencia de qué cambió.

## Cómo empezar

1. **Crea tu repositorio.** En tu cuenta de GitHub, crea un repositorio nuevo y vacío llamado `pedidos-web-taller`.
2. **Sube esta carpeta.** Desde la carpeta de este taller:

   ```bash
   git init -b main
   git add .
   git commit -m "chore: taller Pedidos Web (U1)"
   git remote add origin https://github.com/TU-USUARIO/pedidos-web-taller.git
   git push -u origin main
   ```

3. **Necesitas:** Git, el [SDK de .NET 10](https://dotnet.microsoft.com/download/dotnet/10.0), Rider (o cualquier IDE) y Claude Code 2.1.277 o superior.
4. **Compila y prueba una vez** para descargar los paquetes NuGet:

   ```bash
   cd pedidos-web
   dotnet build
   dotnet test
   ```

   Resultado esperado: los 3 tests de `FolioFormatterTests` fallan con `NotImplementedException`. Es normal: la función todavía no existe.

## Mapa del taller

| # | Módulo | Qué aprendes | Entregable | Lo verifica |
|---|---|---|---|---|
| 01 | [La regla del folio](taller/01-folio.md) | Leer reglas de negocio, implementar sin IA y con IA, escribir tests de casos borde | `pedidos-web/src/.../FolioFormatter.cs` y tests | `dotnet test` + `verificar.sh` |
| 02 | [Mi mapa del SDLC](taller/02-mapa-sdlc.md) | Ubicar la IA en cada etapa y decidir qué firmas tú | `pedidos-web/docs/mapa-sdlc.md` | `verificar.sh` |

Las unidades siguientes (API, totales, CI) se agregan como módulos nuevos cuando el curso avanza.

## Reglas del taller

- **Tú decides, la IA propone.** Revisa cada cambio antes de aceptarlo.
- **Nada de secretos** en el repositorio.
- **El commit y el push los haces tú**, después de leer el diff. Claude no hace commit por ti (está en `AGENTS.md`).
- Si una regla no está escrita, **pregunta**. No la inventes.
