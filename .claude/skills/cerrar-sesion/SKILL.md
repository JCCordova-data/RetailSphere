---
name: cerrar-sesion
description: Cierra la sesión de trabajo. Verifica, actualiza la documentación, propone el commit y genera el resumen para el chat de RetailSphere. Úsalo cuando Jhosep diga que terminó por hoy.
---
1. Ejecuta los pasos de la skill verificar.
2. Revisa `git diff` y confirma que no haya `.env`, contraseñas ni CSV.
3. Actualiza el documento del ticket con lo hecho, las decisiones y lo pendiente.
4. Propón un mensaje de commit y espera aprobación. Si algo está en rojo, propón guardar como trabajo en curso en la rama. No hagas push sin permiso.
5. Entrega este resumen en un bloque de código para pegarlo en el chat:

```
# Avance RetailSphere AAAA-MM-DD
- Ticket y estado:
- Qué escribí yo:
- Qué hizo Claude Code:
- Resultado de dbt build (línea real):
- Decisiones:
- Problemas o dudas:
- Siguiente paso:
```
