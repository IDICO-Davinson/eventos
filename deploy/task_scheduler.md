# Task Scheduler

## Patron recomendado
Separar publicacion y ejecucion. El deploy se ejecuta manualmente cuando cambia un workflow; Task Scheduler ejecuta el `.bat` unico de cada workflow.

1. Publicar el workflow configurado:

```bat
deploy.bat -WorkflowId farmer_event_outside
```

2. Configurar la tarea programada con:
- Program/script: ruta completa al `.bat` del workflow.
- Start in: carpeta del repo o vacio; los wrappers resuelven el repo desde su propia ubicacion.
- Triggers: los propios de cada workflow.

3. Ejemplo de ejecucion manual del mismo wrapper:

```bat
workflows\farmer_event_outside\ejecutar_farmer_event_outside.bat
```

## Workflows actuales
- `workflows\farmer_event_outside\ejecutar_farmer_event_outside.bat`

## Logs
`deploy\run_prod.bat` escribe un log por workflow en `KNIME_LOG_DIR`. Si la variable no existe en `config\env.local.txt`, usa `output\logs`.

## Nota
Si el flujo publica a Tableau o usa endpoints externos, validar expiracion de tokens y conectividad fuera de Git.
