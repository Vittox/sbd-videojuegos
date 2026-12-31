import mysql.connector
import config


def conectar(usuario, clave):
    return mysql.connector.connect(
        host=config.MYSQL_HOST,
        port=config.MYSQL_PORT,
        database=config.MYSQL_DATABASE,
        user=usuario,
        password=clave,
        ssl_disabled=False,
        autocommit=True,
    )


def conectar_auth():
    return conectar(config.USUARIO_AUTH, config.DB_TEST_PASSWORD)


def conectar_rol(rol):
    usuario = config.USUARIOS_POR_ROL[rol]
    return conectar(usuario, config.DB_TEST_PASSWORD)
