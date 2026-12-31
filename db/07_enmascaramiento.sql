USE tienda_juegos;

-- Vista de metodos de pago enmascarados (sin exponer numero ni caducidad cifrados)
CREATE OR REPLACE VIEW v_pagos_enmascarados AS
SELECT
  mp.id_metodo,
  mp.id_cuenta,
  c.nick,
  mp.tipo,
  mp.titular,
  CONCAT('**** **** **** ', mp.ultimos_4) AS numero_enmascarado,
  mp.fecha_alta
FROM metodo_pago mp
JOIN cuenta c ON mp.id_cuenta = c.id_cuenta;

-- Vista de soporte con email enmascarado y sin telefono cifrado ni password_hash
CREATE OR REPLACE VIEW v_cuentas_soporte AS
SELECT
  c.id_cuenta,
  c.nick,
  CONCAT(
    LEFT(SUBSTRING_INDEX(c.email, '@', 1), 1),
    '***@',
    SUBSTRING_INDEX(c.email, '@', -1)
  ) AS email_enmascarado,
  c.pais,
  c.estado,
  c.fecha_registro,
  r.nombre AS rol
FROM cuenta c
JOIN rol r ON c.id_rol = r.id_rol;

-- Permisos de ejemplo para el usuario de moderacion existente
GRANT SELECT ON tienda_juegos.v_pagos_enmascarados TO 'moderador_test'@'%';
GRANT SELECT ON tienda_juegos.v_cuentas_soporte TO 'moderador_test'@'%';

FLUSH PRIVILEGES;
