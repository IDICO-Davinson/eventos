# Deployment

## Estructura operativa

- `workflows/<id>/workflow/`: workflow sanitizado.
- `workflows/<id>/workflow.name`: nombre real del workflow en KNIME.
- `workflows/<id>/nodes.map`: manifiesto de inyeccion.
- `workflows/<id>/ejecutar_<id>.bat`: wrapper unico para Task Scheduler.
- `config/env.local.txt`: valores reales locales, no versionados.
- `deploy/deploy.ps1`: publica workflows al workspace.
- `deploy/sanitize.ps1`: trae cambios desde el workspace y vuelve a tokenizar.

## Configuracion inicial

1. Copiar `config/env.local.example.txt` como `config/env.local.txt`.
2. Completar `KNIME_WORKSPACE`.
3. Completar `KNIME_LOG_DIR` si los logs deben quedar fuera de `output\logs`.
4. Completar las variables reales NetSuite, Salesforce y Tableau usadas por el workflow.

## Deploy

Todos los workflows:

```bat
deploy.bat
```

Un workflow:

```bat
deploy.bat -WorkflowId farmer_event_outside
```

## Sanitize

Despues de editar desde KNIME GUI:

```bat
sanitize.bat -WorkflowId farmer_event_outside
```

## Ejecucion batch

Ejecutar un workflow ya publicado:

```bat
deploy\run_prod.bat farmer_event_outside
```

Para Task Scheduler, apuntar al wrapper propio del workflow:

```bat
workflows\farmer_event_outside\ejecutar_farmer_event_outside.bat
```

El runner escribe logs en `KNIME_LOG_DIR`; si esa variable no existe, usa `output\logs`.

## Antes de commitear

- Confirmar que `config/env.local.txt` no aparece en Git.
- Buscar secretos reales en `workflows/`.
- Revisar `git diff`.
- Actualizar `CHANGELOG.md` y `VERSION` si cambia comportamiento.
