import pandas as pd

# Copiar el input
output_table_1 = input_table_1.copy()

# Crear la columna 'Customer_final'
output_table_1['company_final'] = output_table_1.apply(
    lambda row: row['Netsuite_Name__c'] if pd.notnull(row['Netsuite_Name__c']) and row['Netsuite_Name__c'] != '' 
    else row['company'],
    axis=1
)

# Si Netsuite_Name__c tiene valor → usar ese valor
# Si Netsuite_Name__c está vacío o nulo → usar company
