-- Lab 6: Transacciones
-- Conectate a la base de datos: \c lab_transactions
-- Completa cada ejercicio reemplazando los comentarios con SQL valido

-- ============================================
-- Ejercicio 1: Transferencia basica con BEGIN/COMMIT
-- Transfiere $1,000.00 de Ana Garcia (cuenta 1)
-- a Carlos Lopez (cuenta 2).
-- Debes:
--   1. Iniciar transaccion con BEGIN
--   2. Restar de cuenta origen
--   3. Sumar a cuenta destino
--   4. Registrar el movimiento
--   5. Confirmar con COMMIT
--
-- Saldos esperados despues:
--   Ana: 4000.00, Carlos: 4000.00, Maria: 7500.00
-- ============================================

-- Escribe tu SQL aqui:


-- ============================================
-- Ejercicio 2: Transferencia con ROLLBACK
-- Intenta transferir $500.00 de Carlos (cuenta 2)
-- a Maria (cuenta 3).
-- PERO usa ROLLBACK antes de confirmar para
-- cancelar la operacion.
--
-- Los saldos NO deben cambiar despues del ROLLBACK.
-- Saldos esperados: Ana: 4000.00, Carlos: 4000.00, Maria: 7500.00
-- ============================================

-- Escribe tu SQL aqui:


-- ============================================
-- Ejercicio 3: Transaccion con SAVEPOINT
-- Realiza las siguientes operaciones en UNA transaccion:
--   1. BEGIN
--   2. Transferir $500 de Maria (cuenta 3) a Ana (cuenta 1)
--      - Registrar movimiento
--   3. Crear SAVEPOINT llamado 'despues_primera_transferencia'
--   4. Transferir $2,000 de Maria (cuenta 3) a Carlos (cuenta 2)
--      - Registrar movimiento
--   5. ROLLBACK TO SAVEPOINT 'despues_primera_transferencia'
--      (esto deshace solo la segunda transferencia)
--   6. COMMIT
--
-- Saldos esperados despues:
--   Ana: 4500.00, Carlos: 4000.00, Maria: 7000.00
-- ============================================

-- Escribe tu SQL aqui:


-- ============================================
-- Ejercicio 4: Verificacion final
-- Escribe una consulta que muestre:
--   - Todas las cuentas con sus saldos
--   - El total de movimientos registrados
-- ============================================

-- Consulta de saldos:
-- SELECT id, titular, saldo FROM cuentas ORDER BY id;

-- Consulta de movimientos:
-- SELECT * FROM movimientos ORDER BY fecha;
