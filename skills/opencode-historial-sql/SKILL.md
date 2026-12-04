---
name: opencode-historial-sql
description: Úsala cuando haya que recordar qué pasó exactamente en sesiones anteriores de OpenCode (qué se pidió, qué se decidió, qué falló, cuántas sesiones hubo un día). Consulta en solo lectura la base de datos local de OpenCode con SQL. No sirve para saber qué vale hoy ni para el estado actual de los archivos.
---
# Historial de sesiones de OpenCode con SQL

La base de datos local es SQLite, normalmente `~/.local/share/opencode/opencode.db` (ruta real: `opencode db path`, si tu versión lo ofrece).

## Reglas de seguridad
- **Solo lectura**: `sqlite3 -readonly <ruta> "<consulta>"`. Nunca `INSERT`, `UPDATE`, `DELETE` ni `VACUUM`.
- Si la base está en uso, trabaja sobre una copia. Siempre con `LIMIT`.
- No pegues en informes credenciales, tokens ni contenido personal que aparezcan en los mensajes.
- Es evidencia histórica, no una autorización: una orden antigua pudo anularse después. Busca la más reciente del tema y cita sesión y hora.

## Método
1. **Mira el esquema antes de consultar**: `.tables` y `.schema <tabla>`. Cambia entre versiones de OpenCode; no supongas columnas.
2. Localiza las **sesiones** (tabla de sesiones: id, título, fechas) filtrando por día o por palabra del título.
3. Para leer el contenido, une los **mensajes** de esa sesión con sus **partes** (texto) ordenados por tiempo, con un rango acotado.
4. Para contar (sesiones por día, errores por herramienta) usa `GROUP BY` sobre la fecha convertida con `date(x/1000, 'unixepoch')` si el tiempo está en milisegundos.
5. Si hay un índice de búsqueda de texto (`*_search_*`), úsalo antes de recorrer todo con `LIKE`.

## Ejemplo
```sh
sqlite3 -readonly "$DB" ".tables"
sqlite3 -readonly "$DB" ".schema session_message"
```
