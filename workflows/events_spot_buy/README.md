# events_spot_buy

Workflow KNIME `KNIME_project_events_spot_buy`.

## Proposito

Consolida eventos spot buy desde NetSuite y Salesforce, aplica transformaciones de fechas y companias, y publica el datasource en Tableau Cloud.

## Fuentes

- NetSuite: consultas JDBC y token-based authentication para datos auxiliares.
- Salesforce: objeto `Event` y cuentas asociadas.

## Salidas

- `__TABLEAU_DATASOURCE_EVENTS_SPOT_BUY__`

## Inventario tecnico

- Python legacy extraido: 4
- SQL/SOQL extraidos: 2
- Publicaciones Tableau: 1

## Deploy

```bat
deploy.bat -WorkflowId events_spot_buy
```

## Task Scheduler

```bat
workflows\events_spot_buy\ejecutar_events_spot_buy.bat
```
