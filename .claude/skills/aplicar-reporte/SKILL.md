---
name: aplicar-reporte
description: Convierte un reporte de aprendizaje de SQL o Python en un ticket listo para trabajar en RetailSphere. Úsalo cuando Jhosep pegue un reporte o mencione uno de docs/aprendizaje.
---
1. Si el reporte viene pegado, guárdalo en `docs/aprendizaje/AAAA-MM-DD.md` con la fecha del reporte. Si no, lee el más reciente de esa carpeta: búscalo con `ls docs/aprendizaje`, porque Git la ignora. No lo subas ni copies sus dudas en el ticket, que es público.
2. Si el nivel es "todavía no", no crees ticket: propón un ejercicio corto con tablas del proyecto y termina.
3. Revisa los modelos relacionados para confirmar tablas y columnas reales y no repetir algo que ya existe.
4. Toma el siguiente número libre de `docs/RS-*.md` y propón el ticket: objetivo, pregunta de negocio, qué representa una fila, archivos, criterios de aceptación. Si Jhosep trae un ticket del chat del proyecto, usa ese.
5. Cuando lo apruebe, crea la rama, el documento del ticket y los archivos base, con la descripción y las pruebas en `schema.yml`.
6. Deja la lógica nueva para que la escriba Jhosep: indica el archivo exacto y da una pista, no la solución.
