# events_sievo

Workflow KNIME `KNIME_project_events_SIEVO`.

## Proposito

Consolida eventos SIEVO desde NetSuite y Salesforce, normaliza fechas y companias, y publica el datasource en Tableau Cloud.

## Fuentes

- NetSuite: consultas JDBC y token-based authentication para eventos.
- Salesforce: objeto `Event`.

## Salidas

- `__TABLEAU_DATASOURCE_EVENTS_SIEVO__`

## Inventario tecnico

- Python legacy extraido: 15
- SQL/SOQL extraidos: 2
- Publicaciones Tableau: 1
- Nodos Python con limpieza destructiva neutralizada: 12

## Nota de seguridad

Se neutralizaron scripts Python View legacy que intentaban borrar carpetas del workspace despues de una fecha guardada en el codigo fuente.

## Deploy

```bat
deploy.bat -WorkflowId events_sievo
```

## Task Scheduler

```bat
workflows\events_sievo\ejecutar_events_sievo.bat
```
