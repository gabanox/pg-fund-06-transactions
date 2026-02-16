#!/bin/bash

# Validacion Lab 6: Transacciones
# Verifica que los saldos finales sean correctos

DB="lab_transactions"
PASS=0
FAIL=0
TOTAL=7

echo "============================================"
echo "  Validacion: Transacciones"
echo "============================================"
echo ""

run_query() {
    sudo -u postgres psql -d "$DB" -tAc "$1" 2>/dev/null
}

check() {
    local description="$1"
    local query="$2"
    local expected="$3"

    result=$(run_query "$query")

    if [ "$result" = "$expected" ]; then
        echo "  PASS: $description"
        PASS=$((PASS + 1))
    else
        echo "  FAIL: $description"
        echo "        Esperado: $expected"
        echo "        Obtenido: $result"
        FAIL=$((FAIL + 1))
    fi
}

echo "--- Verificando saldos finales ---"

# Ejercicio 1: Transferencia Ana -> Carlos ($1,000)
# Ejercicio 2: ROLLBACK (no cambia nada)
# Ejercicio 3: SAVEPOINT - Maria -> Ana ($500), rollback Maria -> Carlos

check "Saldo de Ana Garcia (cuenta 1) = 4500.00" \
    "SELECT saldo FROM cuentas WHERE id = 1;" \
    "4500.00"

check "Saldo de Carlos Lopez (cuenta 2) = 4000.00" \
    "SELECT saldo FROM cuentas WHERE id = 2;" \
    "4000.00"

check "Saldo de Maria Torres (cuenta 3) = 7000.00" \
    "SELECT saldo FROM cuentas WHERE id = 3;" \
    "7000.00"

echo ""
echo "--- Verificando suma total (debe ser 15500.00) ---"

check "Suma total de saldos = 15500.00 (conservacion)" \
    "SELECT SUM(saldo) FROM cuentas;" \
    "15500.00"

echo ""
echo "--- Verificando movimientos registrados ---"

check "Movimiento de Ejercicio 1 existe (cuenta 1 -> 2, $1000)" \
    "SELECT COUNT(*) FROM movimientos WHERE cuenta_origen = 1 AND cuenta_destino = 2 AND monto = 1000.00;" \
    "1"

check "Movimiento de Ejercicio 3 existe (cuenta 3 -> 1, $500)" \
    "SELECT COUNT(*) FROM movimientos WHERE cuenta_origen = 3 AND cuenta_destino = 1 AND monto = 500.00;" \
    "1"

check "Movimiento del ROLLBACK TO SAVEPOINT NO existe (cuenta 3 -> 2, $2000)" \
    "SELECT COUNT(*) FROM movimientos WHERE cuenta_origen = 3 AND cuenta_destino = 2 AND monto = 2000.00;" \
    "0"

echo ""
echo "============================================"
echo "  Resultado: $PASS/$TOTAL pruebas pasaron"
echo "============================================"

if [ $PASS -eq $TOTAL ]; then
    echo "  EXCELENTE! Todas las transacciones estan correctas!"
    exit 0
else
    echo "  Revisa los ejercicios marcados como FAIL"
    exit 1
fi
