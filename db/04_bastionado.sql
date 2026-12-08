USE tienda_juegos;

-- 1. Eliminar base de datos de pruebas por defecto (CIS 2.x)
DROP DATABASE IF EXISTS test;

-- 2. Eliminar usuarios anonimos si existieran (CIS 7.x)
DELETE FROM mysql.user WHERE user = '';

-- 3. Desactivar acceso remoto de root: solo administracion local en el contenedor (CIS 7.x)
DROP USER IF EXISTS 'root'@'%';

-- 4. Instalar y configurar politica de complejidad de contrasenas (CIS 7.x)
INSTALL COMPONENT 'file://component_validate_password';
SET PERSIST validate_password.policy = 'MEDIUM';
SET PERSIST validate_password.length = 12;
SET PERSIST validate_password.mixed_case_count = 1;
SET PERSIST validate_password.number_count = 1;
SET PERSIST validate_password.special_char_count = 1;
SET PERSIST validate_password.check_user_name = ON;

-- 5. Aplicar caducidad de 90 dias a las cuentas existentes (CIS 7.x)
ALTER USER 'app_user'@'%' PASSWORD EXPIRE INTERVAL 90 DAY;
ALTER USER 'jugador_test'@'%' PASSWORD EXPIRE INTERVAL 90 DAY;
ALTER USER 'menor_test'@'%' PASSWORD EXPIRE INTERVAL 90 DAY;
ALTER USER 'moderador_test'@'%' PASSWORD EXPIRE INTERVAL 90 DAY;

FLUSH PRIVILEGES;
