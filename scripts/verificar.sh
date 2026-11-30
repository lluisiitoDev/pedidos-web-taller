#!/usr/bin/env bash
# Verifica los entregables del taller (spec, implementación, tests y mapa del SDLC). Se ejecuta desde la raíz del repo.
set -u
cd pedidos-web || { echo "❌ No existe la carpeta pedidos-web"; exit 1; }
FAIL=0
ok()  { echo "✅ $1"; }
bad() { echo "❌ $1"; FAIL=1; }

F=src/PedidosWeb.Core/Folios/FolioFormatter.cs
T=tests/PedidosWeb.Core.Tests/Folios/FolioFormatterTests.cs
M=docs/mapa-sdlc.md

# 01 · Implementación
if [ -f "$F" ] && ! grep -q 'NotImplementedException' "$F"; then ok "01 FormatearFolio implementado"; else bad "01 FormatearFolio todavía lanza NotImplementedException"; fi

# 01 · Cantidad de casos
N=$(grep -cE '^\s*\[(InlineData|Fact|Theory)' "$T" 2>/dev/null)
if [ "${N:-0}" -ge 12 ]; then ok "01 casos de prueba: $N (mínimo 12)"; else bad "01 casos de prueba: ${N:-0} (mínimo 12)"; fi

# 01 · Casos obligatorios (identificados por sus datos)
miss=""
grep -q '1000000' "$T" || miss="$miss límite 1000000;"
grep -q -- '-5' "$T" || miss="$miss número negativo -5;"
grep -q 'SANTI' "$T" || miss="$miss sucursal de 5 letras SANTI;"
grep -q 'ÑUÑO' "$T" || miss="$miss sucursal con Ñ;"
grep -q 'ST1' "$T" || miss="$miss sucursal con número ST1;"
grep -qE 'null|""|"   "' "$T" || miss="$miss sucursal vacía o null;"
grep -q 'Assert.Throws' "$T" || miss="$miss pruebas de excepciones (Assert.Throws);"
if [ -z "$miss" ]; then ok "01 casos obligatorios presentes"; else bad "01 faltan casos:$miss"; fi

# 02 · Spec-first: intent, spec, plan y tasks existen y la spec tiene criterios Dado/Cuando/Entonces
for A in intent.md spec.md plan.md tasks.md; do
  if [ -f "docs/specs/folio/$A" ]; then ok "02 docs/specs/folio/$A existe"; else bad "02 falta docs/specs/folio/$A"; fi
done
if [ -f docs/specs/folio/spec.md ] && [ "$(grep -cE 'Dado|Cuando|Entonces' docs/specs/folio/spec.md)" -ge 15 ]; then ok "02 spec con criterios Dado/Cuando/Entonces"; else bad "02 spec con menos de 15 líneas Dado/Cuando/Entonces (un criterio por regla R1 a R5 y ejemplos)"; fi

# 02 · Mapa del SDLC
if [ -f "$M" ]; then
  FILAS=$(grep -E '^\| [^|]+\|' "$M" | grep -vE '^\| *(Etapa|---)' | awk -F'|' 'NF>=7 { ok=1; for(i=3;i<=7;i++){ gsub(/ /,"",$i); if($i==""){ok=0} } if(ok) n++ } END{print n+0}')
  if [ "$FILAS" -ge 6 ]; then ok "02 mapa del SDLC: $FILAS etapas completas"; else bad "02 mapa del SDLC: $FILAS etapas completas (mínimo 6)"; fi
  if grep -qE '\*\*Autor:\*\* *[^ ]' "$M" && grep -qE '\*\*Fecha:\*\* *[^ ]' "$M"; then ok "02 autor y fecha"; else bad "02 falta autor o fecha"; fi
else
  bad "02 no existe docs/mapa-sdlc.md"
fi

echo
if [ $FAIL -eq 0 ]; then echo "Taller completo 🎉"; else echo "Quedan entregables pendientes."; fi
exit $FAIL
