## Paso 2: Confirmar que los tests fallan

Antes de implementar, comprueba que el punto de partida es el esperado.

### Actividad

1. Abre una terminal en la carpeta `pedidos-web`.
2. Ejecuta:

   ```bash
   dotnet build
   dotnet test
   ```

3. Confirma que los **3 tests** de `FolioFormatterTests` fallan con `System.NotImplementedException`.

Si algo no compila por paquetes NuGet, revisa la conexión a internet y vuelve a ejecutar `dotnet build`. No cambies el código de `FormatearFolio()` todavía.

<details>
<summary>¿Atascado? 🤷</summary><br/>

- Si `dotnet` no existe, instala el [SDK de .NET 10](https://dotnet.microsoft.com/download/dotnet/10.0).
- Si los tests pasan en lugar de fallar, revisa si alguien ya implementó `FormatearFolio()`. Debe empezar con `NotImplementedException`.

</details>
