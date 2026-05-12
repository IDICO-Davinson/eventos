# eventos

Repositorio consolidado para workflows KNIME relacionados con eventos comerciales IDICO.

## Proposito

Centralizar flujos de eventos que integran NetSuite, Salesforce y Tableau, manteniendo versionado, documentacion y sanitizacion de secretos.

## Workflows incluidos

| ID repo | Workflow KNIME | Proposito | Estado |
|---|---|---|---|
| `farmer_event_outside` | `KNIME_project_farmer_event_outside` | Consolida eventos outside/farmer desde NetSuite y Salesforce y publica datasets en Tableau | Migrado / pendiente de validacion funcional |
| `events_spot_buy` | `KNIME_project_events_spot_buy` | Consolida eventos spot buy desde NetSuite y Salesforce y publica dataset en Tableau | Migrado / pendiente de validacion funcional |
| `events_sievo` | `KNIME_project_events_SIEVO` | Consolida eventos SIEVO desde NetSuite y Salesforce y publica dataset en Tableau | Migrado / pendiente de validacion funcional |

## Estructura

- `workflows/<id>/workflow/`: workflow KNIME sanitizado con placeholders.
- `workflows/<id>/nodes.map`: nodos donde se inyectan parametros o codigo Python.
- `workflows/<id>/workflow.name`: nombre real publicado en el workspace KNIME.
- `workflows/<id>/ejecutar_<id>.bat`: wrapper unico para Task Scheduler.
- `workflows/<id>/python/`: fuente versionable de nodos Python legacy.
- `workflows/<id>/sql/extract/`: consultas SQL/SOQL extraidas.
- `config/env.local.example.txt`: variables esperadas sin secretos reales.
- `deploy/`: scripts de deploy, sanitize y ejecucion batch.

## Operacion

1. Copiar `config/env.local.example.txt` como `config/env.local.txt`.
2. Completar valores reales fuera de Git.
3. Publicar todos los workflows:

```bat
deploy.bat
```

4. Publicar un workflow puntual:

```bat
deploy.bat -WorkflowId farmer_event_outside
```

5. Para Task Scheduler, apuntar al wrapper del workflow:

```bat
workflows\farmer_event_outside\ejecutar_farmer_event_outside.bat
```

## Seguridad

El repositorio versiona placeholders `__KEY__`. Los secretos reales viven solo en `config/env.local.txt` y se inyectan al workspace durante `deploy.bat`.
