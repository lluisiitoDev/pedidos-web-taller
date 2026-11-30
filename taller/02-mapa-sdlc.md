# Módulo 02 · Mi mapa del SDLC

Esta página es la **guía** del paso 8 del taller: cómo llenar `pedidos-web/docs/mapa-sdlc.md`. El mapa es el artefacto que el equipo revisa para saber qué confiar de la IA y qué vigilar.

## Qué entregas

1. `pedidos-web/docs/mapa-sdlc.md`, creado en el paso 4 desde [`pedidos-web/docs/plantilla-mapa-sdlc.md`](../pedidos-web/docs/plantilla-mapa-sdlc.md) y completado en el paso 8.
2. La evidencia de las rondas A y B: tiempo, errores y correcciones, en las columnas **Sin IA** y **Con Claude Code**.

Modelo de referencia: el caso de Valentina y TurnoVet en [`caso-scrum-y-sdd.pdf`](caso-scrum-y-sdd.pdf).

## Cómo llenar la tabla

Para cada etapa (requisitos, diseño, código, pruebas, revisión y despliegue, mejora continua):

- **Se delega a Claude:** la tarea concreta, no «Claude escribe el código».
- **Artefacto versionado:** qué queda en el repo (`intent.md`, `spec.md`, `plan.md`, `tasks.md`, tests, PR, documentación).
- **Revisa una persona:** quién y qué revisa.
- **Riesgo:** qué puede salir mal.
- **Evento Scrum:** planificación, daily, revisión o retrospectiva.

Pista: «Código: Claude implementa `FormatearFolio()` según el plan aprobado. Revisa una persona el diff contra la tabla de reglas R1 a R5» es específico. «Código: Claude escribe el código» no sirve.

## Qué revisa el verificador

- El archivo existe en `pedidos-web/docs/mapa-sdlc.md`.
- Tiene **autor** y **fecha**.
- Al menos 6 filas de la tabla tienen contenido en todas sus columnas.

Ejecuta `bash scripts/verificar.sh` desde la raíz del repositorio para ver el estado de todo el taller.

## Antes de dar por terminado

Revisa el diff antes de hacer commit: ¿cumple cada regla de R1 a R5?, ¿hay cambios que no pediste? Después haz el commit y el push tú.
