-- Lab 6: Transacciones
-- Configuracion inicial de la base de datos

CREATE DATABASE lab_transactions;
\c lab_transactions;

-- Tabla de cuentas bancarias
CREATE TABLE cuentas (
    id SERIAL PRIMARY KEY,
    titular VARCHAR(100),
    saldo DECIMAL(12,2) CHECK(saldo >= 0)
);

-- Datos iniciales
INSERT INTO cuentas (id, titular, saldo) VALUES
    (1, 'Ana Garcia', 5000.00),
    (2, 'Carlos Lopez', 3000.00),
    (3, 'Maria Torres', 7500.00);

-- Tabla de movimientos
CREATE TABLE movimientos (
    id SERIAL PRIMARY KEY,
    cuenta_origen INT REFERENCES cuentas(id),
    cuenta_destino INT REFERENCES cuentas(id),
    monto DECIMAL(12,2),
    fecha TIMESTAMP DEFAULT NOW()
);

-- Restablecer secuencia de cuentas
SELECT setval('cuentas_id_seq', 3);
