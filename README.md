# Taller interactivo · Pedidos Web

Taller de la **Unidad 1** del curso *Desarrollando con IA* (Vela LATAM). Trabajas con **un solo proyecto**, `pedidos-web`, y sigues el flujo de la capacitación: primero la spec, después el plan, después el código en pasos chicos.

> Todo el contenido es ficticio y tiene fines educativos.

**[Usar esta plantilla →](https://github.com/lluisiitoDev/pedidos-web-taller/generate)**

## Empezar

1. Pulsa **Use this template** y crea tu repositorio.
2. Clónalo y abre `pedidos-web/PedidosWeb.sln` en Rider o en tu IDE.
3. Lee el primer paso en [`.github/steps/1-fundamentos-y-permisos.md`](.github/steps/1-fundamentos-y-permisos.md).

Necesitas Git, el [SDK de .NET 10](https://dotnet.microsoft.com/download/dotnet/10.0) y Claude Code 2.1.277 o superior.

## Pasos

| # | Paso | Qué haces | Unidad de la capacitación |
|---|---|---|---|
| 1 | [Fundamentos y permisos](.github/steps/1-fundamentos-y-permisos.md) | Confirmas el punto de partida y usas plan mode | U01 |
| 2 | [AGENTS.md](.github/steps/2-agents-md.md) | Verificas que Claude Code lee las reglas del proyecto | U02 |
| 3 | [Intent y spec](.github/steps/3-intent-y-spec.md) | Escribes `intent.md` y `spec.md` con criterios Dado/Cuando/Entonces | U02 |
| 4 | [Ronda A, sin IA](.github/steps/4-ronda-a-sin-ia.md) | Implementas a mano y mides el tiempo | Línea base |
| 5 | [Plan y tareas](.github/steps/5-plan-y-tareas.md) | Haces `plan.md` y `tasks.md` en plan mode | U02 |
| 6 | [Ronda B, en pasos chicos](.github/steps/6-ronda-b-con-claude.md) | Ejecutas cada tarea con tests en verde y commit si pasa | U03 |
| 7 | [Verificar antes de aceptar](.github/steps/7-tres-verbos-y-casos-borde.md) | Escribes los casos borde y aplicas leer, ejecutar y preguntar | U03 |
| 8 | [Mapa del SDLC y commit](.github/steps/8-mapa-y-commit.md) | Completas el mapa y haces tu commit | U01 y cierre |

Material de referencia en [`taller/`](taller/): el caso de Valentina y TurnoVet (`caso-scrum-y-sdd.pdf`).

## Verificación

El workflow [`Verificar taller`](.github/workflows/verificar.yml) corre `dotnet test` y [`scripts/verificar.sh`](scripts/verificar.sh) en cada push. Revisa la pestaña **Actions** para ver qué entregables faltan.

## Reglas

- Un solo proyecto. No crees clones por paso ni por rama.
- Tú decides; la IA propone. Revisa cada cambio antes de aceptarlo.
- Sin spec aprobada no hay código. Sin leer el diff no hay commit.
- Nada de secretos en el repositorio.
- El commit y el push los haces tú.
- Si una regla no está escrita, pregunta. No la inventes.
