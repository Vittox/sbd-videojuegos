USE tienda_juegos;

CREATE OR REPLACE VIEW v_autenticacion AS
SELECT
  c.nick,
  c.password_hash,
  r.nombre AS rol,
  TIMESTAMPDIFF(YEAR, c.fecha_nacimiento, CURDATE()) AS edad
FROM cuenta c
JOIN rol r ON c.id_rol = r.id_rol
WHERE c.estado = 'activa';

CREATE ROLE IF NOT EXISTS 'rol_auth';
GRANT SELECT ON tienda_juegos.v_autenticacion TO 'rol_auth';

CREATE USER IF NOT EXISTS 'app_auth'@'%' IDENTIFIED BY 'Sbd_Test_2026!'
  PASSWORD EXPIRE INTERVAL 90 DAY;
GRANT 'rol_auth' TO 'app_auth'@'%';
SET DEFAULT ROLE ALL TO 'app_auth'@'%';

CREATE OR REPLACE VIEW v_mis_metodos_pago AS
SELECT mp.id_metodo, mp.tipo, mp.ultimos_4
FROM metodo_pago mp
JOIN cuenta c ON mp.id_cuenta = c.id_cuenta
WHERE c.nick = SUBSTRING_INDEX(USER(), '@', 1);

GRANT SELECT ON tienda_juegos.v_mis_metodos_pago TO 'rol_jugador', 'rol_menor';

DROP PROCEDURE IF EXISTS sp_enviar_mensaje;

DELIMITER //

CREATE PROCEDURE sp_enviar_mensaje(
  IN p_emisor VARCHAR(50),
  IN p_receptor VARCHAR(50),
  IN p_texto TEXT
)
BEGIN
  DECLARE v_id_emisor INT;
  DECLARE v_id_receptor INT;

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  SELECT id_cuenta INTO v_id_emisor FROM cuenta WHERE nick = p_emisor;
  SELECT id_cuenta INTO v_id_receptor FROM cuenta WHERE nick = p_receptor;

  IF v_id_emisor IS NULL OR v_id_receptor IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'El emisor o el destinatario no existen';
  END IF;

  IF v_id_emisor = v_id_receptor THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'No puedes enviarte un mensaje a ti mismo';
  END IF;

  IF p_texto IS NULL OR TRIM(p_texto) = '' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'El mensaje no puede estar vacio';
  END IF;

  INSERT INTO mensaje (id_emisor, id_receptor, texto)
  VALUES (v_id_emisor, v_id_receptor, p_texto);

  COMMIT;
END //

DELIMITER ;

GRANT EXECUTE ON PROCEDURE tienda_juegos.sp_enviar_mensaje TO 'rol_jugador', 'rol_menor';

FLUSH PRIVILEGES;
