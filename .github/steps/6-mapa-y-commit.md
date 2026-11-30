## Paso 6: Mapa del SDLC y commit

Cierra la Unidad 1 con el mapa de uso de IA en el ciclo de vida del software y tu primer commit revisado.

### Actividad

1. Lee el caso de Valentina y TurnoVet en [`taller/caso-scrum-y-sdd.pdf`](../../taller/caso-scrum-y-sdd.pdf). Es el modelo para tu mapa.
2. Sigue [`taller/02-mapa-sdlc.md`](../../taller/02-mapa-sdlc.md):
   - Copia `pedidos-web/docs/plantilla-mapa-sdlc.md` como `pedidos-web/docs/mapa-sdlc.md`.
   - Completa **autor** y **fecha**.
   - Llena las seis etapas de la tabla con contenido específico, no genérico.
   - Completa las evidencias de las rondas A y B.
3. Revisa el diff completo antes de hacer commit:

   ```bash
   git diff
   ```

   Pregúntate: ¿cumple cada regla de R1 a R5?, ¿hay cambios que no pediste?
4. Haz el commit y el push tú mismo:

   ```bash
   git add pedidos-web
   git commit -m "feat: FormatearFolio con reglas R1 a R5 y tests de casos borde (U1)"
   git push
   ```

### Antes de dar por terminado

- [ ] `FormatearFolio` ya no lanza `NotImplementedException`.
- [ ] `dotnet test` pasa completo en tu máquina.
- [ ] Hay al menos 12 casos de prueba.
- [ ] Están escritos los casos obligatorios del paso 5.
- [ ] Las evidencias de las rondas A y B están completas en `docs/mapa-sdlc.md`.
- [ ] Leíste el diff antes de hacer el commit.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si el verificador marca el mapa como incompleto, revisa que cada fila de la tabla tenga las cinco columnas llenas y que aparezcan **Autor** y **Fecha**.
- Si no sabes qué poner en «Riesgo», piensa en qué pasaría si el código de Claude estuviera mal y nadie lo revisara.

</details>
