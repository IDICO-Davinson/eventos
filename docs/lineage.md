# Lineage

| Workflow | Fuentes | Transformaciones | Salidas |
|---|---|---|---|
| `farmer_event_outside` | NetSuite, Salesforce | Eventos calendario, estandarizacion, reglas outside/farmer, simulacion House Idico | Tableau Cloud |
| `events_spot_buy` | NetSuite, Salesforce | Eventos spot buy, cruces de compania/cuenta y preparacion para Tableau | Tableau Cloud |
| `events_sievo` | NetSuite, Salesforce | Eventos SIEVO, normalizacion de fechas y preparacion para Tableau | Tableau Cloud |

## Salidas Tableau

- `__TABLEAU_DATASOURCE_EVENTS_OUTSIDE__`
- `__TABLEAU_DATASOURCE_SCORECARD_EVENTS_OUTSIDE__`
- `__TABLEAU_DATASOURCE_EVENTS_SPOT_BUY__`
- `__TABLEAU_DATASOURCE_EVENTS_SIEVO__`
