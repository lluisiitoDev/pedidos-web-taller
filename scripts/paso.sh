#!/usr/bin/env bash
# Verifica los entregables de UN paso del taller. Uso: bash scripts/paso.sh N
# Lo ejecutan los workflows de .github/workflows (un workflow por paso).
# Escribe en $GITHUB_OUTPUT: `passed` (true/false) y `vars` (YAML para la plantilla de resultados).
set -u
N="${1:?Uso: bash scripts/paso.sh N}"
cd "$(dirname "$0")/.." || exit 1

P=pedidos-web
F=$P/src/PedidosWeb.Core/Folios/FolioFormatter.cs
T=$P/tests/PedidosWeb.Core.Tests/Folios/FolioFormatterTests.cs
A=$P/AGENTS.md
M=$P/docs/mapa-sdlc.md
S=$P/docs/specs/folio

ROWS=""
ALL=true

# chk "descripción" comando args...  → registra PASS o FAIL
chk() {
  local desc="$1"; shift
  local ok=true
  "$@" >/dev/null 2>&1 || { ok=false; ALL=false; }
  if [ "$ok" = true ]; then echo "PASS  $desc"; else echo "FAIL  $desc"; fi
  ROWS+="  - description: \"$desc\""$'\n'"    passed: $ok"$'\n'
}

# --- comprobaciones reutilizables ---
build_ok()            { dotnet build "$P/PedidosWeb.sln" --nologo -v q; }
tests_pasan()         { dotnet test "$P/PedidosWeb.sln" --nologo -v q; }
con_not_implemented() { [ -f "$F" ] && grep -q 'NotImplementedException' "$F"; }
sin_not_implemented() { [ -f "$F" ] && ! grep -q 'NotImplementedException' "$F"; }
existe()              { [ -s "$1" ]; }
contiene()            { grep -qiE "$2" "$1"; }                                   # archivo regex
cuenta_ge()           { [ "$(grep -ciE "$2" "$1" 2>/dev/null)" -ge "$3" ]; }     # archivo regex mínimo
sin_claude_md()       { ! git ls-files | grep -qiE '(^|/)CLAUDE\.md$'; }
sin_env()             { ! git ls-files | grep -qiE '(^|/)\.env($|\.)'; }

# spec
criterios_dce()  { local r; for r in Dado Cuando Entonces; do cuenta_ge "$S/spec.md" "^[[:space:]>*_-]*$r" 5 || return 1; done; }
reglas_citadas() { local r; for r in R1 R2 R3 R4 R5; do grep -q "$r" "$S/spec.md" || return 1; done; }
ascii_citado()   { grep -qi 'ascii' "$S/intent.md" "$S/spec.md"; }

# tareas (checklist en tasks.md)
tareas_pendientes_ge3() { cuenta_ge "$S/tasks.md" '^[[:space:]]*[-*] \[ \]' 3; }
tareas_hechas_ge3()     { cuenta_ge "$S/tasks.md" '^[[:space:]]*[-*] \[[xX]\]' 3; }
sin_tareas_pendientes() { [ -f "$S/tasks.md" ] && [ "$(grep -cE '^[[:space:]]*[-*] \[ \]' "$S/tasks.md")" -eq 0 ]; }

# mapa del SDLC: celda(fila, columna)  columna 3 = Sin IA, 4 = Con Claude Code
celda()       { grep -E "^\| *$1" "$M" 2>/dev/null | head -n1 | awk -F'|' -v c="$2" '{x=$c; gsub(/[ \t\r]/,"",x); print x}'; }
tiempo_ok()   { local x; x="$(celda 'Tiempo' "$1")"; [[ "$x" =~ ^[0-9]+([.,][0-9]+)?$ ]]; }
celda_llena() { [ -n "$(celda "$1" "$2")" ]; }
evidencia_col() { tiempo_ok "$1" && celda_llena 'Errores' "$1" && celda_llena 'Qu' "$1"; }
filas_mapa()  { grep -E '^\| [^|]+\|' "$M" | grep -vE '^\| *(Etapa|---)' | awk -F'|' 'NF>=7 { ok=1; for(i=3;i<=7;i++){ gsub(/ /,"",$i); if($i==""){ok=0} } if(ok) n++ } END{print n+0}'; }
mapa_6_etapas() { [ -f "$M" ] && [ "$(filas_mapa)" -ge 6 ]; }
mapa_autor_fecha() { grep -qE '\*\*Autor:\*\* *[^ ]' "$M" && grep -qE '\*\*Fecha:\*\* *[^ ]' "$M"; }

# casos de prueba
casos_ge12() { cuenta_ge "$T" '^[[:space:]]*\[(InlineData|Fact|Theory)' 12; }
casos_obligatorios() {
  local p
  for p in '1000000' '-5' 'SANTI' 'ÑUÑO' 'ST1' 'Assert.Throws'; do grep -q -- "$p" "$T" || return 1; done
  grep -qE 'null|""|"   "' "$T"
}

# pull request (variables de entorno PR_TITLE y PR_BODY)
titulo_ok() { [ "$(printf '%s' "${PR_TITLE:-}" | wc -m)" -ge 10 ]; }
cuerpo_ok() { local s; for s in 'qué cambia' 'por qué' 'cómo probarlo'; do printf '%s' "${PR_BODY:-}" | grep -qi "$s" || return 1; done; }

case "$N" in
  1)
    chk "El proyecto compila en la rama mi-folio" build_ok
    chk "El punto de partida está intacto (FormatearFolio aún lanza NotImplementedException)" con_not_implemented
    ;;
  2)
    chk "AGENTS.md define el flujo spec-first (menciona docs/specs)" contiene "$A" 'docs/specs'
    chk "AGENTS.md conserva los comandos dotnet build y dotnet test" contiene "$A" 'dotnet test'
    chk "No existe CLAUDE.md (Claude Code seguiría leyendo AGENTS.md)" sin_claude_md
    chk "No hay archivos .env versionados" sin_env
    ;;
  3)
    chk "Existe docs/specs/folio/intent.md" existe "$S/intent.md"
    chk "Existe docs/specs/folio/spec.md" existe "$S/spec.md"
    chk "La spec tiene al menos 5 criterios Dado / Cuando / Entonces" criterios_dce
    chk "La spec cita las reglas R1 a R5" reglas_citadas
    chk "Intent o spec explican el límite ASCII del legado (pregunta de la Ñ)" ascii_citado
    ;;
  4)
    chk "FormatearFolio ya no lanza NotImplementedException" sin_not_implemented
    chk "dotnet test pasa" tests_pasan
    chk "Existe docs/mapa-sdlc.md" existe "$M"
    chk "La evidencia Sin IA está completa (tiempo, errores y correcciones)" evidencia_col 3
    ;;
  5)
    chk "Volviste al punto de partida (FormatearFolio lanza NotImplementedException otra vez)" con_not_implemented
    chk "Existe docs/specs/folio/plan.md" existe "$S/plan.md"
    chk "Existe docs/specs/folio/tasks.md" existe "$S/tasks.md"
    chk "tasks.md tiene al menos 3 tareas pendientes (- [ ])" tareas_pendientes_ge3
    chk "La evidencia Sin IA de la ronda A sigue en el mapa" evidencia_col 3
    ;;
  6)
    chk "FormatearFolio ya no lanza NotImplementedException" sin_not_implemented
    chk "dotnet test pasa" tests_pasan
    chk "tasks.md tiene al menos 3 tareas hechas (- [x])" tareas_hechas_ge3
    chk "tasks.md no tiene tareas pendientes" sin_tareas_pendientes
    chk "La evidencia Con Claude Code está completa (tiempo, errores y correcciones)" evidencia_col 4
    ;;
  7)
    chk "Hay al menos 12 casos de prueba" casos_ge12
    chk "Están los casos obligatorios (límites, negativo, Ñ, número, vacíos y Assert.Throws)" casos_obligatorios
    chk "dotnet test pasa" tests_pasan
    ;;
  8)
    chk "docs/mapa-sdlc.md tiene las 6 etapas completas" mapa_6_etapas
    chk "El mapa tiene autor y fecha" mapa_autor_fecha
    chk "La evidencia Sin IA está completa" evidencia_col 3
    chk "La evidencia Con Claude Code está completa" evidencia_col 4
    ;;
  9)
    chk "El título del pull request tiene al menos 10 caracteres" titulo_ok
    chk "La descripción incluye Qué cambia, Por qué y Cómo probarlo" cuerpo_ok
    chk "dotnet test pasa" tests_pasan
    chk "Todos los entregables del taller están completos (scripts/verificar.sh)" bash scripts/verificar.sh
    ;;
  *)
    echo "Paso desconocido: $N"; exit 2 ;;
esac

{
  echo "passed=$ALL"
  echo "vars<<EOV"
  echo "step_number: $N"
  echo "results_table:"
  printf '%s' "$ROWS"
  echo "EOV"
} >> "${GITHUB_OUTPUT:-/dev/stdout}"

exit 0
