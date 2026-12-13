# Verificación email + LinkedIn — paginas_amarillas_aytoalcobendas (v1.1.0, 2026-12-13)

Actualización masiva de la serie `paginas_amarillas_*`: búsqueda por correo y LinkedIn, verificación de correos e importación desde `sc_env_can (open)/enviados.json`.

- LinkedIn corporativo asignado: `https://www.linkedin.com/company/ayuntamiento-de-alcobendas`
- Filas con LinkedIn tras la actualización: 93
- Correos con MX correcto en esta pasada: 1
- Correos importados desde enviados.json: 0

## Corréos con sintaxis válida pero SIN registro MX (revisar)

- `aisotos@aytoalc.org`
- `alcaldia@aytoalc.org`
- `aretolaza@aytoalc.org`
- `asanchezs@aytoalc.org`
- `asistenciavictima@aytoalc.org`
- `bfernandezs@aytoalc.org`
- `bvirto@aytoalc.org`
- `c.asociaciones@aytoalc.org`
- `casamujer@aytoalc.org`
- `ccapdevila@aytoalc.org`
- `cecervantes@aytoalc.org`
- `centrodearte@aytoalc.org`
- `centrodeformacion@aytoalc.org`
- `cggaitan@aytoalc.org`
- `cmartinezc@aytoalc.org`
- `compras@aytoalc.org`
- `comunicacion@aytoalc.org`
- `concejaliaeconomia@aytoalc.org`
- `concejaliaeducacion@aytoalc.org`
- `consultasconsumo@aytoalc.org`
- `contratacion@aytoalc.org`
- `cooperacion@aytoalc.org`
- `crodrigom@aytoalc.org`
- `cultura@aytoalc.org`
- `cvillalon@aytoalc.org`
- `departamentodeurbanismo@aytoalc.org`
- `deportes@aytoalc.org`
- `desarrolloeconomico@aytoalc.org`
- `distritocentro@aytoalc.org`
- `earranz@aytoalc.org`
- `educacion@aytoalc.org`
- `emusicaydanza@aytoalc.org`
- `fcasanova@aytoalc.org`
- `fmartinez@aytoalc.org`
- `fmontenegro@aytoalc.org`
- `infancia@aytoalc.org`
- `info@aytoalc.org`
- `informatica@aytoalc.org`
- `innovaciontecnologica@aytoalc.org`
- `japolo@aytoalc.org`
- `jefaturapolicia@aytoalc.org`
- `jmontero@aytoalc.org`
- `jrodriguezb@aytoalc.org`
- `juventud@aytoalc.org`
- `ludoteca.pjc@aytoalc.org`
- `m.ambiente@aytoalc.org`
- `mayores@aytoalc.org`
- `mcarcas@aytoalc.org`
- `mespin@aytoalc.org`
- `mgarciaa@aytoalc.org`
- `mguadalfajara@aytoalc.org`
- `mjortiz@aytoalc.org`
- `mmartin@aytoalc.org`
- `mmorales@aytoalc.org`
- `movilidadytransportes@aytoalc.org`
- `mrodriguez@aytoalc.org`
- `oculebradas@aytoalc.org`
- `oij@imagina.aytoalc.org`
- `padron@aytoalc.org`
- `participacion@aytoalc.org`
- `piv@aytoalc.org`
- `proteccioncivil@aytoalc.org`
- `psico@aytoalc.org`
- `puntopae@aytoalc.org`
- `rentas@aytoalc.org`
- `rgarciaa@aytoalc.org`
- `sac@aytoalc.org`
- `salud@aytoalc.org`
- `seguridadciudadana@aytoalc.org`
- `tesoreria@aytoalc.org`
- `trafico@aytoalc.org`
- `uac.sciudadana@aytoalc.org`
- `urbanismoylicencias@aytoalc.org`

## Correos con sintaxis inválida (revisar)

- `+34 91 659 76 00`
- `+34 924 00 00 00`
- `28100`
- `Alcorcón`
- `https://www.aytoalc.org/es/ayuntamiento/gobierno-y-administracion/concejalias`

## Ficheros de datos

- CSV `data/contacts.csv`: 81 filas, 67 con LinkedIn
- CSV `data/people.csv`: 27 filas, 26 con LinkedIn

## Avisos

- CRITICO: la carpeta aytoalcobendas contiene datos de Alcorcon (plantilla clonada de Alcobendas con el municipio cambiado). Los correos @aytoalc.org son de un dominio inventado por la plantilla; rehacer los datos con el gobierno municipal real de Alcobendas (alcobendas.org).

## Idiomas de documentación

- es: `README.md`
- en: `docs/README.en.md`
- eu: `docs/README.eu.md`
- ast: `docs/README.ast.md`

## Búsqueda por correo / LinkedIn

```bash
python3 buscar_contactos.py --email texto
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```


Nota: `email_verificacion` = `ok_mx` (sintaxis + MX), `sintaxis_ok_sin_mx`, `sintaxis_invalida` o `sin_correo_publicado`. La titularidad de los correos importados desde enviados.json se infiere del localpart/dominio y debe confirmarse en la fuente oficial. No se han añadido perfiles personales de LinkedIn sin verificación concluyente.
