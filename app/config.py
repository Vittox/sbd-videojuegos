import os
from pathlib import Path
from dotenv import load_dotenv

load_dotenv(Path(__file__).resolve().parent.parent / ".env")

MYSQL_HOST = os.getenv("MYSQL_HOST", "127.0.0.1")
MYSQL_PORT = int(os.getenv("MYSQL_PORT", "3306"))
MYSQL_DATABASE = os.getenv("MYSQL_DATABASE", "tienda_juegos")
DB_TEST_PASSWORD = os.getenv("APP_DB_TEST_PASSWORD", "")

USUARIO_AUTH = "app_auth"

USUARIOS_POR_ROL = {
    "jugador": "jugador_test",
    "menor": "menor_test",
    "moderador": "moderador_test",
}
