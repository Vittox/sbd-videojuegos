USE tienda_juegos;

-- 1. Ampliar columnas sensibles para almacenar tokens Fernet (AES-128-CBC + HMAC)
ALTER TABLE metodo_pago
  MODIFY COLUMN caducidad VARCHAR(255) NOT NULL,
  ADD COLUMN ultimos_4 CHAR(4) NOT NULL DEFAULT '0000' AFTER numero;

ALTER TABLE cuenta
  MODIFY COLUMN telefono VARCHAR(255) NOT NULL;

-- 2. Activar cifrado en reposo de InnoDB (tablespace) en tablas sensibles
ALTER TABLE cuenta ENCRYPTION = 'Y';
ALTER TABLE metodo_pago ENCRYPTION = 'Y';
ALTER TABLE compra ENCRYPTION = 'Y';
ALTER TABLE mensaje ENCRYPTION = 'Y';
