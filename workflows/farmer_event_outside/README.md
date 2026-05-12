# farmer_event_outside

Workflow KNIME `KNIME_project_farmer_event_outside`.

## Proposito

Consolida eventos comerciales outside/farmer desde NetSuite y Salesforce, estandariza nombres y paises, aplica reglas de asignacion de outside y publica datasets en Tableau Cloud.

## Fuentes

- NetSuite calendario de eventos.
- Salesforce eventos y cuentas.
- NetSuite customer data auxiliar en produccion y sandbox.

## Salidas

- `__TABLEAU_DATASOURCE_EVENTS_OUTSIDE__`
- `__TABLEAU_DATASOURCE_SCORECARD_EVENTS_OUTSIDE__`

## Inventario tecnico

- Python legacy extraido: 7
- SQL/SOQL extraidos: 4
- Publicaciones Tableau: 2

## Deploy

```bat
deploy.bat -WorkflowId farmer_event_outside
```

## Task Scheduler

```bat
workflows\farmer_event_outside\ejecutar_farmer_event_outside.bat
```
