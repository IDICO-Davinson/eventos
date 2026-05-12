# AGENTS

## Objetivo
Guia para agentes o asistentes que agreguen workflows KNIME al repositorio consolidado de eventos IDICO.

## Regla base
- Cada workflow vive en `workflows/<id>/`.
- El workflow versionado vive en `workflows/<id>/workflow/` con placeholders, no secretos reales.
- Cada paquete tiene `workflow.name` con el nombre real publicado en KNIME.
- Cada paquete tiene `nodes.map` con rutas relativas a `workflows/<id>/workflow/`.
- Los secretos reales viven en `config/env.local.txt`, que no se versiona.

## Flujo para agregar un workflow
1. Identificar la carpeta real en el workspace KNIME.
2. Crear `workflows/<id>/workflow/`.
3. Copiar el workflow excluyendo `.artifacts`, `internal`, `port_*`, `.savedWithData`, `.knimeLock` y exports locales.
4. Detectar nodos sensibles: DB Connector, NetSuite, Tableau, Python, HTTP, correos y tokens.
5. Reemplazar valores reales por placeholders `__KEY__`.
6. Extraer codigo Python a `workflows/<id>/python/`.
7. Extraer SQL relevante a `workflows/<id>/sql/extract/`.
8. Crear o actualizar `workflows/<id>/nodes.map`.
9. Agregar variables nuevas a `config/env.local.example.txt`.
10. Documentar README, lineage, dependencies, schedule y owner.
11. Validar con `deploy.bat -WorkflowId <id>`.

## Contrato de nodes.map
Formato:

```text
<ruta_relativa_settings.xml>    <modo>    [<source_file>]
```

Modos:
- `replace`: reemplaza tokens `__KEY__` en `settings.xml`.
- `python`: inyecta `sourceCode` desde un archivo relativo al paquete del workflow.

Ejemplo:

```text
DB Connector (#466)/settings.xml             replace
Python View _legacy_ (#1655)/settings.xml    python    python/python_view_1655.py
```

## Alertas
Detenerse y revisar si:
- Aparecen credenciales reales en archivos versionados.
- `nodes.map` referencia rutas inexistentes.
- Un workflow nuevo tiene owner o schedule incompatible con el repositorio consolidado.
- No se puede distinguir si NetSuite es JDBC o nodo nativo.
