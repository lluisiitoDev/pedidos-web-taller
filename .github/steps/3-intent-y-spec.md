## Paso 3: Primero el qué, luego el cómo (intent y spec)

El flujo de la unidad 2 es este:

```
intent.md  →  spec.md  →  plan.md  →  tasks.md
Qué y por qué   Reglas y criterios   Cómo (plan mode)   Pasos chicos
```

**Sin spec aprobada no hay código.** Sin leer el diff no hay commit.

### Pregunta de comprensión

Antes de escribir la spec, responde:

> ¿Por qué la regla R3 no acepta la `Ñ`, aunque sea una letra del español?

Pista: el sistema legado guarda el código de sucursal en un campo ASCII de 4 caracteres.

### Actividad

1. Crea `pedidos-web/docs/specs/folio/intent.md` con:
   - **Qué:** generar el folio `PED-{SUCURSAL}-{NUMERO}`.
   - **Por qué:** el cliente debe encontrar sus pedidos antiguos con el mismo código que aparece en la factura.
   - **Fuera de alcance:** cualquier otro formato, cualquier otra regla.
2. Crea `pedidos-web/docs/specs/folio/spec.md`. Escribe **un criterio por regla R1 a R5** en formato Dado / Cuando / Entonces. Ejemplo:

   ```
   Dado un número 0
   Cuando se formatea el folio con sucursal "STGO"
   Entonces se lanza ArgumentOutOfRangeException
   ```

   Cubre también los ejemplos de la tabla de `pedidos-web/README.md`.
3. Revisa tu spec con esta pregunta: ¿puede alguien verificar cada criterio con un test sin preguntarte nada? Si no, reescríbelo.

> La spec es tuya. Claude Code no la escribe por ti en este paso.

### Antes de avanzar

- [ ] `intent.md` y `spec.md` existen en `pedidos-web/docs/specs/folio/`.
- [ ] La spec tiene un criterio por cada regla R1 a R5.
- [ ] Respondiste la pregunta sobre la Ñ.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si no sabes qué poner en un criterio, mira la tabla de ejemplos de `pedidos-web/README.md`.
- Si una regla no aparece escrita, pregunta. No la inventes.

</details>
