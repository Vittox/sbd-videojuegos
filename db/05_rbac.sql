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
