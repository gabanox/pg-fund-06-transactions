# Transacciones

## Descripcion
Domina el control transaccional: BEGIN, COMMIT, ROLLBACK y SAVEPOINT para operaciones atomicas.

## Instrucciones

### Conexion a PostgreSQL
```bash
psql -U postgres -h localhost
# Password: postgres
```

Luego conectate a la base de datos del laboratorio:
```sql
\c lab_transactions
```

### Datos iniciales

La base de datos viene con 3 cuentas bancarias:

| ID | Titular | Saldo |
|----|---------|-------|
| 1 | Ana Garcia | $5,000.00 |
| 2 | Carlos Lopez | $3,000.00 |
| 3 | Maria Torres | $7,500.00 |

### Ejercicios

Abre el archivo `src/transactions.sql` y completa cada ejercicio:

1. **Transferencia con BEGIN/COMMIT**: Transfiere $1,000 de Ana a Carlos, registrando el movimiento
2. **ROLLBACK**: Inicia una transferencia de Carlos a Maria pero cancela con ROLLBACK
3. **SAVEPOINT**: Realiza dos transferencias en una transaccion, deshaz solo la segunda con ROLLBACK TO SAVEPOINT
4. **Verificacion**: Consulta los saldos finales y movimientos registrados

### Saldos esperados al final

| ID | Titular | Saldo Final |
|----|---------|-------------|
| 1 | Ana Garcia | $4,500.00 |
| 2 | Carlos Lopez | $4,000.00 |
| 3 | Maria Torres | $7,000.00 |

### Conceptos clave

| Comando | Descripcion |
|---------|-------------|
| `BEGIN` | Inicia una transaccion |
| `COMMIT` | Confirma todos los cambios de la transaccion |
| `ROLLBACK` | Deshace todos los cambios de la transaccion |
| `SAVEPOINT nombre` | Crea un punto de restauracion dentro de la transaccion |
| `ROLLBACK TO SAVEPOINT nombre` | Deshace hasta el savepoint (sin cerrar la transaccion) |

### Ejecutar tu solucion
```bash
psql -U postgres -h localhost -d lab_transactions -f src/transactions.sql
```

## Validacion
```bash
./validate.sh
```
