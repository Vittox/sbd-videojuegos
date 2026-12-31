# Plataforma de videojuegos online — Proyecto SBD 2026-27

Miembros: Victor Castro Quesada, Oscar Fernandez Andujar

## Datos del proyecto

| | |
|---|---|
| Proyecto | Proyecto integrador: diseño, bastionado y auditoría de una base de datos MySQL |
| Caso de negocio | Plataforma de videojuegos online (n.º 4) |
| Asignatura | Seguridad en las Bases de Datos |
| Titulación | Grado en Ciberseguridad · ENTI-UB · Curso 2026-27 |
| Profesor | Eduard Lara |
| Repositorio |https://github.com/Vittox/sbd-videojuegos  |

## Integrantes

| Nombre |
|---|
| Victor Castro Quesada |
|---|
| Oscar Fernandez Andujar |
|---|

## Enunciado

Resumen del enunciado oficial del proyecto (Proyecto_integrador_Seguridad_BD_2026-27.pdf, 5 de octubre de 2026).

### Presentación

Cada equipo diseña, bastiona y audita una base de datos MySQL conectada a una aplicación en Python. El trabajo se entrega en cinco hitos (M0 a M4) y termina con un informe de auditoría de seguridad y una defensa oral. Peso en la nota final: 15 % en evaluación continuada (AC2) y 30 % en evaluación única (AU1).

### Escenario

Somos el departamento de seguridad de una organización que acaba de digitalizar su gestión. La dirección nos encarga desplegar su base de datos, protegerla y demostrar con evidencias que es segura. Nuestro caso: **plataforma de videojuegos online** (datos sensibles principales: cuentas, compras in-game, chats y menores de edad).

Requisitos mínimos del sistema:

- Al menos 8 tablas relacionadas, con claves primarias y foráneas.
- Al menos 3 categorías de datos sensibles (personales, financieros, de salud…).
- Al menos 4 perfiles de usuario distintos.
- Al menos 500 filas de datos sintéticos generados con un script (por ejemplo con Faker). Prohibido usar datos reales.
- Una aplicación en Python (consola o Flask) que permita iniciar sesión, consultar y modificar datos según el perfil.

### Organización y entorno

- Grupos de 3 a 4 personas. Cada persona es responsable de al menos un apartado técnico por hito y debe constar en el informe.
- MySQL 8.x desplegado con Docker Compose. Python 3.11 o superior con mysql-connector-python o PyMySQL.
- Credenciales en variables de entorno o en un fichero `.env` excluido del repositorio.
- Repositorio Git privado compartido con el profesor. Cada miembro hace commits con su propia cuenta.
- Comparativa (U11): Oracle Database Free o SQL Server Developer, en Docker.
- El entorno debe poder levantarse desde cero con `docker compose up` y las instrucciones del README. Si no arranca, el hito no se evalúa.
- No se permite generar con IA el código, las configuraciones ni el texto de los informes. En cada hito hay demostración en clase y preguntas a cualquier miembro del grupo.

### Hitos

| Hito | Contenido | Unidades · RA |
|---|---|---|
| M0 | Arranque y modelo de amenazas: modelo E-R, esquema MySQL, Docker Compose, datos sintéticos, clasificación de datos por sensibilidad (público, interno, confidencial, restringido) y modelo de amenazas inicial (activos, amenazas por dimensión CIA, probabilidad e impacto). | U1 · RA1 |
| M1 | Vistas de seguridad (2 de columnas y 2 de filas), 2 transacciones críticas con COMMIT y ROLLBACK, reproducción de lectura sucia, no repetible y fantasma con dos sesiones, y justificación del nivel de aislamiento. | U2-U4 · RA2-RA4 |
| M2 | Bastionado con CIS Benchmark (al menos 10 controles, antes y después), limpieza de cuentas por defecto, matriz RBAC con mínimo privilegio, implementación con CREATE ROLE, GRANT y REVOKE, y pruebas de denegación. | U5-U6 · RA5-RA6 |
| M3 | Aplicación Python con login y 4 funcionalidades, rama vulnerable a inyección SQL (2 técnicas) y su corrección con consultas parametrizadas, hash y salt (bcrypt o Argon2), cifrado de 2 columnas, enmascaramiento en vistas y cifrado en reposo (tablespace InnoDB). | U7, U8, U10 · RA7, RA8, RA10 |
| M4 | Política de backups con RPO y RTO, script automatizado y cifrado, simulación de desastre con recuperación a un punto en el tiempo, auditoría nativa en Oracle o SQL Server y comparativa con MySQL. | U9, U11 · RA9, RA11 |

Entregables de M0: esquema SQL, script de datos, `docker-compose.yml`, README, informe M0 con el diagrama E-R y la tabla de amenazas.

### Entrega

- Plazo: 23:59 del día anterior a la sesión indicada.
- PDF del informe del hito (`SBD_Grupo<n>_M<n>.pdf`) y enlace al repositorio.
- Etiqueta Git del hito (M0, M1…, FINAL) creada antes del plazo. Se evalúa el código de esa etiqueta.

### Defensa oral

20 minutos por grupo en la última sesión: exposición (8 min), demostración en directo (7 min) y preguntas individuales (5 min). La nota de la defensa es individual.

### Rúbrica

| Parte | Peso |
|---|---|
| M0 — Arranque y modelo de amenazas | 5 % |
| M1 — Vistas, transacciones y aislamiento | 15 % |
| M2 — Bastionado y control de acceso | 15 % |
| M3 — Aplicación segura, SQLi y cifrado | 20 % |
| M4 — Resiliencia y comparativa | 15 % |
| Informe final de auditoría | 15 % |
| Defensa oral (individual) | 15 % |

### Penalizaciones

- Entrega fuera de plazo: −10 % por día, hasta 3 días. Después, el hito vale 0.
- Entorno que no arranca siguiendo el README: el hito no se evalúa hasta que se corrija.
- Credenciales reales o secretos subidos al repositorio: −1 punto en el hito.
- Uso de IA no permitido o trabajo que el autor no sabe explicar: 0 en la parte afectada.

## Requisitos
- Docker y Docker Compose
- Python 3.11+

## Puesta en marcha
1. `cp .env.example .env` (en Windows: `copy .env.example .env`) y rellenar los valores. `MYSQL_DATABASE` debe ser `tienda_juegos`.
2. `docker compose up -d --build` y esperar a que el contenedor figure como `healthy` (`docker compose ps`). Los scripts de `db/` (`01_esquema.sql` a `08_acceso_app.sql`) se cargan solos por orden alfabético la primera vez, con el volumen vacío. `docker compose up` construye la imagen de MySQL con `mysql/custom.cnf` y el fichero del keyring ya creados con dueño `mysql`.
3. `python -m venv .venv`, activar el entorno y `pip install -r requirements.txt`.
4. `python db/seed_datos_v2.py` carga los datos sintéticos (950 filas con la semilla por defecto). Con `--reset` vacía las tablas y vuelve a cargar.
5. Para probar desde cero: `docker compose down -v` y volver al paso 2.

6. `python app/main.py` arranca la aplicación. Se entra con cualquiera de las cuentas de prueba de jugador o moderador (por ejemplo `jugador_test`) y la contraseña de `SEED_TEST_PASSWORD`. Necesita `APP_ENCRYPTION_KEY` y `APP_DB_TEST_PASSWORD` en el `.env`.

## Usuarios de prueba
Todos son datos sintéticos. La contraseña de las cuentas de aplicación se define en la variable `SEED_TEST_PASSWORD` del `.env`. Si no se define, el script genera una aleatoria y la muestra una sola vez al terminar.

| Rol | Usuario | Dónde está la contraseña |
|-----|---------|---------------------------|
| Administrador | admin_test | `SEED_TEST_PASSWORD` en `.env` |
| Moderador | moderador_test | `SEED_TEST_PASSWORD` en `.env` |
| DevOps | devops_test | `SEED_TEST_PASSWORD` en `.env` |
| Creador | creador_test | `SEED_TEST_PASSWORD` en `.env` |
| Distribuidor | distribuidor_test | `SEED_TEST_PASSWORD` en `.env` |
| Jugador | jugador_test | `SEED_TEST_PASSWORD` en `.env` |
| Jugador menor de edad | menor_test | `SEED_TEST_PASSWORD` en `.env` |

### Usuarios de MySQL (M1 y M2)
Se crean en `db/02_vistas.sql` (y `dba_test` en `db/05_rbac.sql`). Desde M2 ningún usuario tiene permisos directos: todo llega a través de un rol (ver más abajo). Ninguno puede leer las tablas base:

| Usuario MySQL | Rol | Perfil simulado | Vistas autorizadas | Contraseña |
|---------------|-----|-----------------|--------------------|------------|
| `jugador_test` | `rol_jugador` | Jugador mayor de edad | `v_cuentas_publicas`, `v_catalogo_disponible`, `v_mis_compras`, `v_mis_mensajes` | `Sbd_Test_2026!` |
| `menor_test` | `rol_menor` | Jugador menor de edad (14 años) | `v_cuentas_publicas`, `v_catalogo_disponible`, `v_mis_compras`, `v_mis_mensajes` | `Sbd_Test_2026!` |
| `moderador_test` | `rol_moderador` | Moderador / Analítica | `v_cuentas_publicas`, `v_compras_analitica` | `Sbd_Test_2026!` |
| `dba_test` | `rol_dba` | Administración diaria de la base de datos | Todos los objetos de `tienda_juegos` (sin privilegios globales) | `Sbd_Test_2026!` |

## Bastionado y control de acceso (M2)

### Configuración del servidor (`mysql/custom.cnf`)
| Control | Valor |
|---------|-------|
| Carga de ficheros locales | `local_infile = OFF` |
| Directorio de import/export | `secure_file_priv = /var/lib/mysql-files/` |
| Modo SQL estricto | `sql_mode` con `STRICT_ALL_TABLES`, `ONLY_FULL_GROUP_BY`, `NO_ZERO_DATE`, `ERROR_FOR_DIVISION_BY_ZERO`... |
| Registro de errores | `log_error_verbosity = 3` |
| Consultas lentas | `slow_query_log = ON`, `long_query_time = 2` |
| Log general | `general_log = OFF` |
| Caducidad de contraseñas | `default_password_lifetime = 90` |
| Roles | `activate_all_roles_on_login = ON` |
| Conexiones cifradas | `require_secure_transport = ON` |
| Resolución de nombres | `skip_name_resolve = ON` |
| Límites de conexión | `max_user_connections = 20`, `max_connect_errors = 10` |
| Sesiones inactivas | `wait_timeout = 600`, `interactive_timeout = 600` |

### Limpieza de cuentas y contraseñas (`db/04_bastionado.sql`)
- Se elimina la base de datos `test` y los usuarios anónimos.
- Se elimina `root@'%'`. **root solo puede entrar en local, desde dentro del contenedor:** `docker compose exec db mysql -uroot -p`. No hay acceso remoto de root.
- Se instala `component_validate_password` (política MEDIUM, 12 caracteres mínimo, mayúscula, número y símbolo, sin contener el nombre de usuario).
- Las cuentas existentes caducan a los 90 días.

### Roles (`db/05_rbac.sql`)
Los roles de negocio no tienen privilegios sobre tablas base: solo `SELECT` sobre las vistas de M1 y `EXECUTE` sobre los procedimientos de M1. Si intentan otra cosa, MySQL responde `ERROR 1142` (tabla/vista) o `ERROR 1370` (procedimiento).

| Objeto | `rol_jugador` | `rol_menor` | `rol_moderador` | `rol_dba` |
|--------|:---:|:---:|:---:|:---:|
| `v_cuentas_publicas` | SELECT | SELECT | SELECT | SELECT |
| `v_catalogo_disponible` | SELECT | SELECT | - | SELECT |
| `v_mis_compras` | SELECT | SELECT | - | SELECT |
| `v_mis_mensajes` | SELECT | SELECT | - | SELECT |
| `v_compras_analitica` | - | - | SELECT | SELECT |
| `sp_comprar_juego` | EXECUTE | EXECUTE | - | EXECUTE |
| `sp_comprar_objeto` | EXECUTE | EXECUTE | - | EXECUTE |
| Tablas base | - | - | - | DML y DDL sobre `tienda_juegos.*` |
| Privilegios globales / `GRANT OPTION` | - | - | - | - |

`rol_dba` es la cuenta de administración del día a día; no tiene privilegios globales ni puede conceder permisos.

## Cifrado y enmascaramiento (M3 · parte A)

### Cifrado de columnas (`app/seguridad.py`, `db/06_cifrado.sql`)
- `cuenta.telefono` y `metodo_pago.numero`/`caducidad` se cifran con Fernet (AES-128 en modo CBC + HMAC) antes de guardarlos; la clave vive en `APP_ENCRYPTION_KEY` (`.env`), nunca en el repositorio.
- `metodo_pago.ultimos_4` guarda en claro solo los 4 últimos dígitos, para poder mostrarlos sin descifrar nada.
- Las contraseñas de las cuentas siguen con hash `bcrypt` y sal aleatoria, como ya hacía `seed_datos_v2.py` desde M0.
- Las tablas `cuenta`, `metodo_pago`, `compra` y `mensaje` tienen activado `ENCRYPTION = 'Y'` (cifrado de tablespace de InnoDB), con la clave maestra gestionada por el componente `component_keyring_file` de MySQL. El keyring vive dentro del contenedor, así que siempre hay que resetear con `docker compose down -v` (datos y keyring a la vez).

### Enmascaramiento por rol (`db/07_enmascaramiento.sql`)
- `v_pagos_enmascarados`: a moderación solo le llegan el tipo de método y `**** **** **** XXXX`, nunca el número ni la caducidad reales.
- `v_cuentas_soporte`: expone el correo solo con la primera letra (`m***@dominio.com`) y no incluye ni el teléfono ni el hash de contraseña.

## Aplicación segura y control de inyección SQL (M3 · parte B)

### Conexión y autenticación (`app/config.py`, `app/db.py`, `app/main.py`)
La aplicación separa el inicio de sesión del propio usuario (comprobación de `nick` y contraseña) del acceso a los datos (rol RBAC de M2):

1. Con una cuenta MySQL de solo lectura (`app_auth`, rol `rol_auth`) se consulta `v_autenticacion`, una vista nueva que expone únicamente `nick`, `password_hash`, `rol` y `edad`. Esta cuenta no ve ni tablas ni el resto de vistas.
2. La contraseña introducida se comprueba con `verificar_password()` (bcrypt) contra el hash devuelto.
3. Según el rol y la edad de la cuenta, la aplicación abre una segunda conexión como `jugador_test`, `menor_test` o `moderador_test` (los mismos usuarios RBAC de M2), y toda la sesión transcurre con los privilegios mínimos de ese rol.
4. Cualquier error de conexión o de consulta se captura con `try/except mysql.connector.Error` y se muestra un mensaje genérico; solo se enseña el texto real cuando es un error de negocio (`ERROR 1644`, lanzado con `SIGNAL` desde los procedimientos de M1), nunca una traza interna.

La conexión usa TLS porque el servidor lo exige desde M2 (`require_secure_transport = ON`); el conector lo negocia solo.

### Funcionalidades
| Opción | Tipo | Cómo accede a los datos |
|---|---|---|
| Ver catálogo (con búsqueda por título) | Lectura | `v_catalogo_disponible` |
| Ver mis compras y mis mensajes | Lectura | `v_mis_compras`, `v_mis_mensajes` |
| Comprar un juego | Escritura | `sp_comprar_juego` (M1), lista los métodos de pago con `v_mis_metodos_pago` (`db/08_acceso_app.sql`) |
| Enviar un mensaje | Escritura | `sp_enviar_mensaje` (`db/08_acceso_app.sql`), nuevo procedimiento con el mismo patrón que M1: valida y lanza `SIGNAL` si el destinatario no existe o el mensaje está vacío |

### Inyección SQL: rama vulnerable y mitigación
En la rama `vulnerable` (solo para la demostración, nunca se despliega), dos consultas se montan concatenando el texto del usuario en vez de usar parámetros:

- **Login (in-band, UNION):** `obtener_rol()` construye `"... WHERE nick = '" + nick + "'"`. Como `verificar_password()` solo compara el hash que devuelve la consulta, basta con inyectar un `UNION SELECT` que aporte un hash de contraseña conocido por el atacante para entrar con cualquier rol, sin conocer ninguna cuenta real.
- **Búsqueda en el catálogo (ciega, basada en tiempo):** `ver_catalogo()` construye `"... WHERE titulo LIKE '%" + termino + "%'"`. Con un término como `Destino Esas' AND IF(SUBSTRING(USER(),1,1)='j',SLEEP(5),0)-- -` la respuesta tarda 5 segundos si la condición es cierta y nada si no, así que se pueden sacar datos letra a letra sin ver ningún error. La consulta queda registrada en el slow query log con su `Query_time`.

En `main` (rama por defecto), ambas consultas usan marcadores `%s` y pasan los valores como parámetros al conector, que los trata siempre como datos y no como SQL. Además se valida la longitud del `nick` antes de consultar. Repitiendo los mismos ataques contra esta versión, MySQL los trata como texto literal y no encuentra ninguna coincidencia.

## Uso de IA
Nuestro uso de IA ha sido en un enfoque estructural de datos ayudándonos a como repartir y decidir cuáles eran los datos más importantes en los esquemas en base a nuestro criterio, también los archivos faker de relleno de datos los cuales han sido muy tediosos con muchos errores y pruebas y por pura optimización nos hemos apoyado a en pulir el código y informes como Readme ya que la claridad con la cual genera los informes markdown nos facilita a que se vea el proyecto mejor en GitHub. 

## Estructura
- db/       esquema (`01_esquema.sql`), vistas de seguridad (`02_vistas.sql`), transacciones ACID (`03_transacciones.sql`), bastionado (`04_bastionado.sql`), roles y privilegios RBAC (`05_rbac.sql`), cifrado (`06_cifrado.sql`), enmascaramiento (`07_enmascaramiento.sql`), autenticación y mensajería de la app (`08_acceso_app.sql`), script de datos (`seed_datos_v2.py`)
- mysql/    configuración endurecida del servidor (`custom.cnf`) y `Dockerfile` que la incluye en la imagen de MySQL (montarla desde Windows hace que MySQL la ignore por ser world-writable)
- app/      aplicación Python: `config.py`, `db.py`, `seguridad.py` (hash/cifrado), `main.py` (login + catálogo, historial, compra, mensajería). La rama `vulnerable` trae una versión de `main.py` sin parametrizar, para la demostración de inyección SQL
- backup/   scripts de backup y restauración
- docs/     informes de hito e informe final