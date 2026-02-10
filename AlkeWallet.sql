-- ======================================================
-- PROYECTO: ALKE WALLET - FUNDAMENTOS DE BD
-- ======================================================

-- 1. CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE AlkeWallet;
USE AlkeWallet;

-- 2. CREACIÓN DE TABLAS (DDL)
-- Tabla Moneda: Almacena divisastipos de moneda disponibles
CREATE TABLE Moneda (
    currency_id INT PRIMARY KEY AUTO_INCREMENT,
    currency_name VARCHAR(50) NOT NULL,
    currency_symbol VARCHAR(10) NOT NULL
);

-- Tabla Usuario: Datos de clientes y su saldo
CREATE TABLE Usuario (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(100) UNIQUE NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    saldo DECIMAL(15, 2) DEFAULT 0.00,
    currency_id INT,
    FOREIGN KEY (currency_id) REFERENCES Moneda(currency_id)
);

-- Tabla Transaccion: Historial de movimientos
CREATE TABLE Transaccion (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    sender_user_id INT,
    receiver_user_id INT,
    importe DECIMAL(15, 2) NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    currency_id INT,
    FOREIGN KEY (sender_user_id) REFERENCES Usuario(user_id),
    FOREIGN KEY (receiver_user_id) REFERENCES Usuario(user_id),
    FOREIGN KEY (currency_id) REFERENCES Moneda(currency_id)
);

-- 3. INSERCIÓN DE DATOS INICIALES (DML)
INSERT INTO Moneda (currency_name, currency_symbol) 
VALUES ('Dólar', '$'), ('Euro', '€'), ('Peso Chileno', '$');

INSERT INTO Usuario (nombre, correo_electronico, contrasena, saldo, currency_id) 
VALUES ('Juan Perez', 'juan@mail.com', 'pass123', 5000.00, 1),
       ('Maria Garcia', 'maria@mail.com', 'pass456', 2000.00, 1);

INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, currency_id) 
VALUES (1, 2, 500.00, 1);

-- 4. CONSULTAS REQUERIDAS
-- Obtener moneda de un usuario específico
SELECT u.nombre, m.currency_name 
FROM Usuario u 
JOIN Moneda m ON u.currency_id = m.currency_id 
WHERE u.user_id = 1;

-- Listar todas las transacciones
SELECT * FROM Transaccion;

-- Listar transacciones de un usuario específico (ID 1)
SELECT * FROM Transaccion WHERE sender_user_id = 1 OR receiver_user_id = 1;

-- Modificar correo electrónico
UPDATE Usuario SET correo_electronico = 'nuevo_correo@mail.com' WHERE user_id = 1;

-- Eliminar una transacción específica
DELETE FROM Transaccion WHERE transaction_id = 1;
