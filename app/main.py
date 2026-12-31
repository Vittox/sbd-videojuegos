import mysql.connector
import config
import db
from seguridad import verificar_password


def obtener_rol(nick, password):
    conexion = db.conectar_auth()
    cursor = conexion.cursor(dictionary=True)
    try:
        cursor.execute(
            "SELECT password_hash, rol, edad FROM v_autenticacion WHERE nick = %s",
            (nick,),
        )
        fila = cursor.fetchone()
    except mysql.connector.Error:
        print("No se pudo comprobar el usuario.")
        return None
    finally:
        cursor.close()
        conexion.close()

    if fila is None:
        return None
    if not verificar_password(password, fila["password_hash"]):
        return None

    if fila["rol"] == "Moderador":
        return "moderador"
    if fila["rol"] == "Jugador" and fila["edad"] is not None and fila["edad"] < 18:
        return "menor"
    if fila["rol"] == "Jugador":
        return "jugador"
    return None


def iniciar_sesion():
    print("=== Inicio de sesion ===")
    nick = input("Nick: ").strip()
    password = input("Contrasena: ")

    if not nick or len(nick) > 50:
        print("Nick no valido.")
        return None, None

    rol = obtener_rol(nick, password)
    if rol is None:
        print("Usuario o contrasena incorrectos, o tu rol no tiene acceso a esta aplicacion.")
        return None, None

    try:
        conexion = db.conectar_rol(rol)
    except mysql.connector.Error:
        print("No se pudo abrir la sesion de base de datos.")
        return None, None

    print(f"Sesion iniciada como {nick} ({rol})")
    return conexion, nick


def ver_catalogo(conexion):
    termino = input("Buscar por titulo (vacio para ver todo): ").strip()
    cursor = conexion.cursor(dictionary=True)
    try:
        if termino:
            cursor.execute(
                "SELECT id_juego, titulo, precio, clasificacion_edad, categoria "
                "FROM v_catalogo_disponible WHERE titulo LIKE %s",
                (f"%{termino}%",),
            )
        else:
            cursor.execute(
                "SELECT id_juego, titulo, precio, clasificacion_edad, categoria FROM v_catalogo_disponible"
            )
        filas = cursor.fetchall()
    except mysql.connector.Error:
        print("No se pudo consultar el catalogo.")
        filas = []
    finally:
        cursor.close()

    if not filas:
        print("No hay juegos disponibles para tu cuenta.")
        return
    for f in filas:
        print(f"{f['id_juego']}: {f['titulo']} - {f['precio']} EUR - +{f['clasificacion_edad']} - {f['categoria']}")


def ver_historial(conexion):
    cursor = conexion.cursor(dictionary=True)
    print("--- Tus compras ---")
    try:
        cursor.execute(
            "SELECT numero_factura, producto, importe, fecha, estado FROM v_mis_compras"
        )
        compras = cursor.fetchall()
    except mysql.connector.Error:
        print("No se pudo consultar tus compras.")
        compras = []
    if not compras:
        print("Todavia no tienes compras.")
    for c in compras:
        print(f"{c['numero_factura']} - {c['producto']} - {c['importe']} EUR - {c['estado']}")

    print("--- Tus mensajes ---")
    try:
        cursor.execute(
            "SELECT emisor, receptor, texto, fecha FROM v_mis_mensajes ORDER BY fecha DESC"
        )
        mensajes = cursor.fetchall()
    except mysql.connector.Error:
        print("No se pudo consultar tus mensajes.")
        mensajes = []
    if not mensajes:
        print("No tienes mensajes.")
    for m in mensajes:
        print(f"{m['fecha']} - {m['emisor']} -> {m['receptor']}: {m['texto']}")
    cursor.close()


def comprar_juego(conexion, nick):
    cursor = conexion.cursor(dictionary=True)
    try:
        cursor.execute("SELECT id_metodo, tipo, ultimos_4 FROM v_mis_metodos_pago")
        metodos = cursor.fetchall()
    except mysql.connector.Error:
        print("No se pudo consultar tus metodos de pago.")
        cursor.close()
        return

    if not metodos:
        print("No tienes ningun metodo de pago dado de alta.")
        cursor.close()
        return

    print("Tus metodos de pago:")
    for m in metodos:
        print(f"{m['id_metodo']}: {m['tipo']} termina en {m['ultimos_4']}")

    try:
        id_juego = int(input("Id del juego a comprar: ").strip())
        id_metodo = int(input("Id del metodo de pago: ").strip())
    except ValueError:
        print("Datos no validos.")
        cursor.close()
        return

    try:
        cursor.execute("SELECT id_cuenta FROM v_cuentas_publicas WHERE nick = %s", (nick,))
        yo = cursor.fetchone()
        if yo is None:
            print("No se encontro tu cuenta.")
            return

        cursor.execute(
            "CALL sp_comprar_juego(%s, %s, %s, %s)",
            (yo["id_cuenta"], id_juego, id_metodo, "127.0.0.1"),
        )
        resultado = None
        for conjunto in cursor.stored_results():
            resultado = conjunto.fetchone()
        conexion.commit()
        if resultado:
            print(f"Compra realizada. Factura {resultado[1]}, importe {resultado[2]} EUR.")
    except mysql.connector.Error as err:
        conexion.rollback()
        if err.errno == 1644:
            print(f"No se pudo completar la compra: {err.msg}")
        else:
            print("No se pudo completar la compra.")
    finally:
        cursor.close()


def enviar_mensaje(conexion, nick):
    receptor = input("Nick del destinatario: ").strip()
    texto = input("Mensaje: ").strip()

    if not receptor or not texto:
        print("Faltan datos.")
        return

    cursor = conexion.cursor()
    try:
        cursor.execute("CALL sp_enviar_mensaje(%s, %s, %s)", (nick, receptor, texto))
        conexion.commit()
        print("Mensaje enviado.")
    except mysql.connector.Error as err:
        conexion.rollback()
        if err.errno == 1644:
            print(f"No se pudo enviar el mensaje: {err.msg}")
        else:
            print("No se pudo enviar el mensaje.")
    finally:
        cursor.close()


def menu(conexion, nick):
    while True:
        print()
        print("1. Ver catalogo")
        print("2. Ver mis compras y mensajes")
        print("3. Comprar un juego")
        print("4. Enviar un mensaje")
        print("5. Salir")
        opcion = input("Opcion: ").strip()

        if opcion == "1":
            ver_catalogo(conexion)
        elif opcion == "2":
            ver_historial(conexion)
        elif opcion == "3":
            comprar_juego(conexion, nick)
        elif opcion == "4":
            enviar_mensaje(conexion, nick)
        elif opcion == "5":
            break
        else:
            print("Opcion no valida.")


def main():
    conexion, nick = iniciar_sesion()
    if conexion is None:
        return
    try:
        menu(conexion, nick)
    finally:
        conexion.close()


if __name__ == "__main__":
    main()
