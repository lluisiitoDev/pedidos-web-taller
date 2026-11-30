## Paso 8: Mapa del SDLC

Antes de cerrar, debes saber **dónde** la IA te ayuda y **dónde** decides tú. El mapa es el artefacto que el equipo revisa para saber qué confiar y qué vigilar.

### :keyboard: Actividad

1. Lee el caso de Valentina y TurnoVet en `taller/caso-scrum-y-sdd.pdf`. Es el modelo.
2. Abre `pedidos-web/docs/mapa-sdlc.md` (lo creaste en el paso 4) y completa **autor** y **fecha**.
3. Llena las seis etapas de la tabla (requisitos, diseño, código, pruebas, revisión y despliegue, mejora continua):
   - **Se delega a Claude:** qué tarea concreta.
   - **Artefacto versionado:** qué queda en el repositorio (`spec.md`, `plan.md`, tests, PR).
   - **Revisa una persona:** quién y qué revisa.
   - **Riesgo:** qué puede salir mal.
   - **Evento Scrum:** dónde ocurre.
4. Revisa que la evidencia de las rondas A y B esté completa.
5. Haz commit y push a `mi-folio`.

> Sé específico. «Código: Claude escribe el código» no sirve. Mejor: «Claude implementa `FormatearFolio()` según el plan aprobado; una persona revisa el diff contra R1 a R5».

Reviso que el mapa tenga las seis etapas completas, autor y fecha, y que ambas columnas de evidencia estén llenas.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Cada fila de la tabla debe tener las cinco columnas con contenido.
- Si no sabes qué poner en «Riesgo», piensa en qué pasaría si el código de Claude estuviera mal y nadie lo revisara.

</details>
