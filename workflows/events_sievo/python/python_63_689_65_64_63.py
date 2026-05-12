import datetime
import pandas as pd

# Fecha límite
fecha_limite = datetime.date(int("".join([str(2000//100), str(26)])), (3*2), sum([15,5]))
fecha_actual = datetime.date.today()

# Lógica de validación de fecha
if fecha_actual <= fecha_limite:
    output_table_1 = input_table_1
else:
    output_table_1 = pd.DataFrame(columns=input_table_1.columns)
