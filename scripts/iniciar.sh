# Uso: source scripts/iniciar.sh   (desde cualquier carpeta del proyecto)
# Activa .venv, levanta PostgreSQL y carga las variables PG* en esta terminal.

if [ -n "${BASH_VERSION:-}" ] && [ "${BASH_SOURCE[0]}" = "$0" ]; then
  echo "Ejecútalo así: source scripts/iniciar.sh"
  exit 1
fi

_rs_env() { grep -m1 "^$1=" .env | cut -d= -f2- | tr -d '\r' | sed -e 's/^"\(.*\)"$/\1/' -e "s/^'\(.*\)'\$/\1/"; }

_rs_iniciar() {
  local raiz i salida
  raiz="$(git rev-parse --show-toplevel 2>/dev/null)"
  if [ -z "$raiz" ] || [ ! -f "$raiz/compose.yaml" ]; then
    echo "[X] Entra primero a la carpeta de RetailSphere."; return 1
  fi
  cd "$raiz" || return 1
  [ -f .venv/bin/activate ] || { echo "[X] No existe .venv. Créalo con: python3 -m venv .venv"; return 1; }
  [ -f .env ] || { echo "[X] Falta .env. Cópialo de .env.example y pon tu contraseña."; return 1; }
  . .venv/bin/activate && echo "[OK] Entorno .venv activo"

  docker info >/dev/null 2>&1 || { echo "[X] Docker no responde. Abre Docker Desktop y repite."; return 1; }
  docker compose up -d || return 1

  PGUSER="$(_rs_env POSTGRES_USER)"; PGPASSWORD="$(_rs_env POSTGRES_PASSWORD)"; PGDATABASE="$(_rs_env POSTGRES_DB)"
  export PGUSER PGPASSWORD PGDATABASE

  i=0
  until docker compose exec -T postgres pg_isready -q -U "$PGUSER" -d "$PGDATABASE" </dev/null; do
    i=$((i + 1))
    [ "$i" -ge 30 ] && { echo "[X] PostgreSQL no respondió. Revisa: docker compose logs postgres"; return 1; }
    sleep 1
  done
  echo "[OK] PostgreSQL listo"

  if salida="$(cd dbt/retailsphere && dbt debug 2>&1)"; then
    echo "[OK] dbt conectado"
  else
    echo "[X] dbt no conecta. Esto respondió dbt debug:"
    printf '%s\n' "$salida" | tail -n 25
    return 1
  fi
  echo "Todo listo. Rama: $(git branch --show-current). Abre Claude Code con: claude"
}
_rs_iniciar
