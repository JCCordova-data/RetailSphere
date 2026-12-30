# RetailSphere

Pipeline ELT de e-commerce (dataset Olist): 9 CSV -> Python (psycopg) -> PostgreSQL 18 en Docker -> dbt Core -> Power BI.
Proyecto de portafolio de Jhosep, estudiante que se prepara para prácticas de datos. Responde en español.

## Entorno
- WSL2 Ubuntu con zsh, Python 3.12 en `.venv`, Docker Desktop.
- Jhosep arranca con `source scripts/iniciar.sh` y luego abre `claude` en esa misma terminal, así heredas `.venv` y las variables `PG*`.
- Si faltan las variables o PostgreSQL no responde, pídele salir y correr ese script. No le pidas la contraseña ni la muestres.

## Comandos
- Base de datos: `docker compose ps` y `docker compose exec -T postgres pg_isready -U retailsphere -d retailsphere`
- dbt (desde `dbt/retailsphere`): `dbt debug`, `dbt build`, `dbt build --select <modelo>+`
- Validar CSV sin tocar la base: `python -m src.ingest_raw all --dry-run`
- Pruebas de Python (raíz): `python -m unittest discover -s tests -p "<archivo>.py" -v`, con `test_ingest_orders`, `test_ingest_raw`, `test_profile_csv` y `test_explore_orders`
- `tests/test_ingest_orders_integration.py` escribe en una base de pruebas: no lo corras sin permiso.

## Estructura
- `src/`: ingesta y perfilado. `sql/`: creación de tablas raw.
- `dbt/retailsphere/models/clean` (silver) y `models/analytics` (gold). Pruebas propias en `dbt/retailsphere/tests/`.
- `docs/RS-0XX.md`: un documento por ticket, desde RS-045. `docs/aprendizaje/`: reportes de estudio, solo locales (Git los ignora).

## Convenciones
- SQL: CTEs con nombres claros, palabras clave en mayúsculas, `ref()` y `source()`, nunca nombres de tabla fijos.
- Todo modelo nuevo lleva descripción y pruebas en `schema.yml`, y deja claro qué representa una fila.
- Una rama por ticket: `rs-045-descripcion-corta`. Commits pequeños: `feat:`, `fix:`, `docs:`, `test:`.
- Idioma: README, docs, comentarios de código, descripciones de YAML y commits nuevos en inglés. Las respuestas a Jhosep, en español.

## Modo aprendizaje (importante)
- La lógica del tema que Jhosep está estudiando la escribe ÉL. Da pistas, revisa y explica; no entregues la solución salvo que la pida expresamente después de intentarlo.
- Sí puedes hacer lo repetitivo: archivos base, YAML, documentación, correr pruebas, leer errores.
- Explica en una o dos líneas el porqué de cada cambio.

## Pide permiso antes de
- `docker compose down -v`, `--replace`, `DROP`, `TRUNCATE` o volver a crear tablas raw
- instalar dependencias, hacer commit, push, tag o release
- crear o cambiar cualquier recurso de AWS

## Nunca
- Leer, mostrar o subir `.env`, contraseñas o claves, tampoco con `env`, `printenv` o `echo $PGPASSWORD`. Subir los CSV.
- Subir `docs/aprendizaje/` a Git (nada de `git add -f`).
- Inventar resultados: reporta la salida real.
