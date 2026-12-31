USE tienda_juegos;

-- ============================================================================
-- M2 - Control de acceso RBAC con minimo privilegio
-- Los roles de negocio solo acceden a las vistas de 02_vistas.sql y a los
-- procedimientos de 03_transacciones.sql. Ninguno tiene privilegios sobre las
-- tablas base ni privilegios globales.
-- ============================================================================

-- 1. Roles
CREATE ROLE IF NOT EXISTS 'rol_jugador', 'rol_menor', 'rol_moderador', 'rol_dba';

-- 2. rol_jugador: jugador mayor de edad
GRANT SELECT ON tienda_juegos.v_cuentas_publicas   TO 'rol_jugador';
GRANT SELECT ON tienda_juegos.v_catalogo_disponible TO 'rol_jugador';
GRANT SELECT ON tienda_juegos.v_mis_compras        TO 'rol_jugador';
GRANT SELECT ON tienda_juegos.v_mis_mensajes       TO 'rol_jugador';
GRANT EXECUTE ON PROCEDURE tienda_juegos.sp_comprar_juego  TO 'rol_jugador';
GRANT EXECUTE ON PROCEDURE tienda_juegos.sp_comprar_objeto TO 'rol_jugador';

-- 3. rol_menor: mismas vistas; el filtro por edad lo aplican la vista de catalogo
--    y el propio procedimiento (mitiga T09)
GRANT SELECT ON tienda_juegos.v_cuentas_publicas   TO 'rol_menor';
GRANT SELECT ON tienda_juegos.v_catalogo_disponible TO 'rol_menor';
GRANT SELECT ON tienda_juegos.v_mis_compras        TO 'rol_menor';
GRANT SELECT ON tienda_juegos.v_mis_mensajes       TO 'rol_menor';
GRANT EXECUTE ON PROCEDURE tienda_juegos.sp_comprar_juego  TO 'rol_menor';
GRANT EXECUTE ON PROCEDURE tienda_juegos.sp_comprar_objeto TO 'rol_menor';

-- 4. rol_moderador: solo lectura de vistas de moderacion y analitica, sin transacciones
GRANT SELECT ON tienda_juegos.v_cuentas_publicas  TO 'rol_moderador';
GRANT SELECT ON tienda_juegos.v_compras_analitica TO 'rol_moderador';

-- 5. rol_dba: administracion diaria de la base de datos, sin privilegios globales
--    y sin GRANT OPTION. root queda reservado a la administracion local.
GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES, INDEX, TRIGGER,
      CREATE, ALTER, DROP, CREATE VIEW, SHOW VIEW,
      CREATE ROUTINE, ALTER ROUTINE, EXECUTE
  ON tienda_juegos.* TO 'rol_dba';

-- ============================================================================
-- 6. Cuenta de administracion (la contrasena cumple validate_password de 04)
-- ============================================================================
CREATE USER IF NOT EXISTS 'dba_test'@'%' IDENTIFIED BY 'Sbd_Test_2026!'
  PASSWORD EXPIRE INTERVAL 90 DAY;

-- ============================================================================
-- 7. Retirar los permisos directos concedidos en 02_vistas.sql
-- ============================================================================
REVOKE IF EXISTS SELECT ON tienda_juegos.v_cuentas_publicas
  FROM 'jugador_test'@'%', 'menor_test'@'%', 'moderador_test'@'%';
REVOKE IF EXISTS SELECT ON tienda_juegos.v_catalogo_disponible
  FROM 'jugador_test'@'%', 'menor_test'@'%';
REVOKE IF EXISTS SELECT ON tienda_juegos.v_mis_compras
  FROM 'jugador_test'@'%', 'menor_test'@'%';
REVOKE IF EXISTS SELECT ON tienda_juegos.v_mis_mensajes
  FROM 'jugador_test'@'%', 'menor_test'@'%';
REVOKE IF EXISTS SELECT ON tienda_juegos.v_compras_analitica
  FROM 'moderador_test'@'%';

-- ============================================================================
-- 8. Vincular usuarios y roles; el rol se activa en cada conexion
-- ============================================================================
GRANT 'rol_jugador'   TO 'jugador_test'@'%';
GRANT 'rol_menor'     TO 'menor_test'@'%';
GRANT 'rol_moderador' TO 'moderador_test'@'%';
GRANT 'rol_dba'       TO 'dba_test'@'%';

SET DEFAULT ROLE ALL TO
  'jugador_test'@'%', 'menor_test'@'%', 'moderador_test'@'%', 'dba_test'@'%';
