# Módulo 02 · Mi mapa del SDLC

## Para qué sirve

Antes de dar por cerrada la Unidad 1, debes saber **dónde** la IA te ayuda y **dónde** decides tú. Este mapa es el artefacto que el equipo revisa para saber qué confiar y qué vigilar.

## Pasos

1. Abre `pedidos-web/docs/plantilla-mapa-sdlc.md` y cópiala como `pedidos-web/docs/mapa-sdlc.md`.
2. Completa **autor** y **fecha**.
3. Llena la tabla por etapa (requisitos, diseño, código, pruebas, revisión y despliegue, mejora continua):
   - **Se delega a Claude:** qué tarea concreta.
   - **Artefacto versionado:** qué queda en el repo (spec, plan, tests, PR, documentación).
   - **Revisa una persona:** quién y qué revisa.
   - **Riesgo:** qué puede salir mal.
   - **Evento Scrum:** dónde ocurre (planificación, daily, revisión, retrospectiva).
4. Completa la sección **Evidencia del paso 2**, con las dos rondas del módulo 01: tiempo, errores y qué corregiste.

## Qué revisa el verificador

- El archivo existe en `pedidos-web/docs/mapa-sdlc.md`.
- Tiene autor y fecha.
- Al menos 6 filas de la tabla tienen contenido en todas sus columnas.

## Pista

Tu mapa debe ser específico. "Código: Claude escribe el código" no sirve. Mejor: "Código: Claude implementa `FormatearFolio()` según el plan aprobado. Revisa una persona el diff contra la tabla de reglas R1 a R5."
