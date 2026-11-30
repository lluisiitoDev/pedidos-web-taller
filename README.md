# Taller interactivo · Pedidos Web

Taller de la **Unidad 1** del curso *Desarrollando con IA* (Vela LATAM). Implementas una regla de negocio real, el folio, a mano y con Claude Code, y dejas evidencia de qué cambió.

> Todo el contenido es ficticio y tiene fines educativos.

**[Usar esta plantilla →](https://github.com/lluisiitoDev/pedidos-web-taller/generate)**

## Empezar

1. Pulsa **Use this template** y crea tu repositorio.
2. Clónalo y abre `pedidos-web/PedidosWeb.sln` en Rider o en tu IDE.
3. Lee el primer paso en [`.github/steps/1-leer-el-contrato.md`](.github/steps/1-leer-el-contrato.md).

Necesitas Git, el [SDK de .NET 10](https://dotnet.microsoft.com/download/dotnet/10.0) y Claude Code 2.1.277 o superior.

## Pasos

| # | Paso | Qué haces |
|---|---|---|
| 1 | [Leer el contrato](.github/steps/1-leer-el-contrato.md) | Entiendes la regla R1 a R5 y respondes la pregunta de comprensión |
| 2 | [Tests en rojo](.github/steps/2-tests-en-rojo.md) | Confirmas que los 3 tests fallan con `NotImplementedException` |
| 3 | [Ronda A, sin IA](.github/steps/3-ronda-a-sin-ia.md) | Implementas `FormatearFolio()` a mano y mides el tiempo |
| 4 | [Ronda B, con Claude Code](.github/steps/4-ronda-b-con-claude.md) | Repites la implementación con plan mode y comparas |
| 5 | [Casos borde](.github/steps/5-casos-borde.md) | Escribes los tests que faltan |
| 6 | [Mapa del SDLC y commit](.github/steps/6-mapa-y-commit.md) | Completas el mapa de IA en el ciclo de vida y haces tu commit |

El material de referencia está en [`taller/`](taller/) (módulos 01 y 02 y el caso de Valentina y TurnoVet).

## Verificación

El workflow [`Verificar taller`](.github/workflows/verificar.yml) corre `dotnet test` y el script [`scripts/verificar.sh`](scripts/verificar.sh) en cada push. Revisa la pestaña **Actions** para ver qué entregables faltan.

## Reglas

- Tú decides; la IA propone. Revisa cada cambio antes de aceptarlo.
- Nada de secretos en el repositorio.
- El commit y el push los haces tú, después de leer el diff.
- Si una regla no está escrita, pregunta. No la inventes.
