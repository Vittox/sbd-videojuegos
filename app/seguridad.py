import os
import bcrypt
from cryptography.fernet import Fernet, InvalidToken
from dotenv import load_dotenv

load_dotenv()


def _obtener_fernet() -> Fernet:
    clave = os.getenv("APP_ENCRYPTION_KEY", "").strip()
    if not clave:
        raise RuntimeError("Falta APP_ENCRYPTION_KEY en el entorno (.env).")
    return Fernet(clave.encode("utf-8"))


def hashear_password(password: str) -> str:
    sal = bcrypt.gensalt(rounds=12)
    return bcrypt.hashpw(password.encode("utf-8"), sal).decode("utf-8")


def verificar_password(password: str, password_hash: str) -> bool:
    if not password or not password_hash:
        return False
    return bcrypt.checkpw(password.encode("utf-8"), password_hash.encode("utf-8"))


def cifrar_dato(texto: str) -> str:
    if texto is None:
        raise ValueError("No se puede cifrar un valor nulo.")
    return _obtener_fernet().encrypt(texto.encode("utf-8")).decode("utf-8")


def descifrar_dato(token: str) -> str:
    try:
        return _obtener_fernet().decrypt(token.encode("utf-8")).decode("utf-8")
    except InvalidToken as exc:
        raise ValueError("No se pudo descifrar el dato (clave invalida o dato alterado).") from exc


def enmascarar_pago(numero: str) -> str:
    limpio = "".join(numero.split())
    if len(limpio) <= 4:
        return "****"
    return f"**** **** **** {limpio[-4:]}"


def enmascarar_email(email: str) -> str:
    usuario, separador, dominio = email.partition("@")
    if not separador or not usuario:
        return "***"
    return f"{usuario[0]}***@{dominio}"
