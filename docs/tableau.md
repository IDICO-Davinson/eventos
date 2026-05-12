# Tableau

## Cuando aplica
Usar este documento si el workflow:
- publica datasource
- actualiza workbook
- deja archivo consumido por Tableau

## Documentar siempre
- Server o Cloud
- Site
- Project
- Tab padre o seccion del sitio
- Datasource o workbook destino
- Metodo de autenticacion
- Token o credencial requerida
- Dependencia con schedule de refresh

## Repositorio tematico Tableau
Si varias vistas pertenecen al mismo sitio y tab padre, pueden convivir en un solo repo tematico. Documentar claramente que workflow publica cada vista.

## Buenas practicas
- No subir PATs o secretos a Git
- Usar tokens por ambiente
- Registrar expiracion y owner del token
