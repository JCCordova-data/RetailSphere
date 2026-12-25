---
name: verificar
description: Comprueba que RetailSphere funciona. Revisa la base de datos, corre las pruebas de Python y dbt build, y resume el resultado. Úsalo al empezar, antes de un commit o cuando algo falle.
---
1. Revisa `git status --short` y la rama actual.
2. Comprueba PostgreSQL con `docker compose exec -T postgres pg_isready -U retailsphere -d retailsphere`. Si falla, o faltan las variables PG*, detente y pide salir y ejecutar `source scripts/iniciar.sh`.
3. Corre las cuatro pruebas de Python sin conexión que indica CLAUDE.md.
4. Desde `dbt/retailsphere`, corre `dbt build`.
5. Muestra una tabla corta: paso, resultado, detalle. Copia la línea final real de dbt (PASS, WARN, ERROR).
6. Si algo falla, explica la causa probable y propón el arreglo, pero no cambies nada todavía.
