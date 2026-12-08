USE festivales;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 1;

START TRANSACTION;

INSERT INTO Asistente
    (dni, nombre, apellidos, email, edad,
     codigoPulsera, metodoPago, saldo)
VALUES
    ('DOC001', 'Claudia', 'Santamaría Pérez',
     'claudia@example.com', 20, 'P001', 'Tarjeta', 0.00),
    ('DOC002', 'Ana', 'López Martín',
     'ana@example.com', 22, 'P002', 'Tarjeta', 0.00),
    ('PRUEBA01', 'Lucía', 'García Pérez',
     'lucia.prueba@example.com', 18, NULL, NULL, 0.00),
    ('PRUEBA02', 'Marta', 'López García',
     'marta@example.com', 21, NULL, NULL, 0.00);

INSERT INTO Recinto
    (recintoId, nombre, ubicacionRec,
     aforoMax, asistentesPresentes)
VALUES
    (1, 'Recinto Bahía', 'Cádiz', 1500, 0);

INSERT INTO Zona
    (zonaId, nombreZona, capacidad, recintoId)
VALUES
    (1, 'General', 1000, 1);

INSERT INTO Escenario
    (escenarioId, nombre, capacidad, zonaId)
VALUES
    (1, 'Principal', 800, 1);

INSERT INTO Festival
    (festivalId, nombre, fechaInicio, fechaFin, recintoId)
VALUES
    (1, 'Festival Bahia Sound',
     '2026-12-10', '2026-12-12', 1);

INSERT INTO TipoEntrada
    (tipoEntradaId, nombre, precio, stockMaximo, festivalId)
VALUES
    (1, 'General', 30.00, 1000, 1);

INSERT INTO TipoEntradaZona
    (tipoEntradaZonaId, tipoEntradaId, zonaId)
VALUES
    (1, 1, 1);

INSERT INTO Entrada
    (codigo, precio, fechaEvento, valida, dni, tipoEntradaId)
VALUES
    ('E001', 30.00, '2026-12-10', TRUE, 'DOC001', 1),
    ('E002', 30.00, '2026-12-10', TRUE, 'DOC002', 1);

INSERT INTO RegistroAcceso
    (registroAccesoId, fechaHora, tipoMovimiento,
     dni, recintoId)
VALUES
    (1, '2026-12-10 18:00:00', 'ENTRADA', 'DOC001', 1),
    (2, '2026-12-10 23:00:00', 'SALIDA', 'DOC001', 1);

INSERT INTO Patrocinador
    (patrocinadorId, nombre, email, telefono)
VALUES
    (1, 'Bebidas del Sur',
     'contacto@bebidasdelsur.com', '600111222'),
    (2, 'Radio Bahia',
     'info@radiobahia.com', '600333444');

INSERT INTO Patrocinio
    (festivalId, patrocinadorId, aportacionEconomica)
VALUES
    (1, 1, 5000.00),
    (1, 2, 2500.00);

INSERT INTO Artista
    (artistaId, nombre, generoMusical)
VALUES
    (1, 'Grupo Horizonte', 'Pop'),
    (2, 'DJ Marina', 'Electronica');

INSERT INTO Actuacion
    (actuacionId, fecha, horaInicio, horaFin,
     festivalId, escenarioId, artistaId)
VALUES
    (1, '2026-12-10', '20:00:00', '21:30:00', 1, 1, 1),
    (2, '2026-12-10', '22:00:00', '23:30:00', 1, 1, 2);

INSERT INTO Comercio
    (comercioId, nombre, tipo, recintoId)
VALUES
    (1, 'Bar Principal', 'Restauracion', 1),
    (2, 'Tienda Oficial', 'Merchandising', 1);

-- Recarga de Claudia anterior a sus compras.
INSERT INTO TransaccionCashless
    (transaccionId, fechaHora, importe, dni)
VALUES
    (4, '2026-12-10 18:30:00', 50.00, 'DOC001');

INSERT INTO Recarga (transaccionId, metodoPago)
VALUES (4, 'Tarjeta');

UPDATE Asistente
SET saldo = saldo + 50.00
WHERE dni = 'DOC001';

-- Recarga de Ana.
INSERT INTO TransaccionCashless
    (transaccionId, fechaHora, importe, dni)
VALUES
    (2, '2026-12-10 19:00:00', 20.00, 'DOC002');

INSERT INTO Recarga (transaccionId, metodoPago)
VALUES (2, 'Tarjeta');

UPDATE Asistente
SET saldo = saldo + 20.00
WHERE dni = 'DOC002';

-- Primera compra de Claudia.
INSERT INTO TransaccionCashless
    (transaccionId, fechaHora, importe, dni)
VALUES
    (1, '2026-12-10 20:00:00', 10.00, 'DOC001');

INSERT INTO Venta (transaccionId, comercioId)
VALUES (1, 1);

UPDATE Asistente
SET saldo = saldo - 10.00
WHERE dni = 'DOC001';

-- Segunda compra de Claudia.
INSERT INTO TransaccionCashless
    (transaccionId, fechaHora, importe, dni)
VALUES
    (3, '2026-12-10 21:00:00', 15.00, 'DOC001');

INSERT INTO Venta (transaccionId, comercioId)
VALUES (3, 2);

UPDATE Asistente
SET saldo = saldo - 15.00
WHERE dni = 'DOC001';

SELECT dni, nombre, saldo
FROM Asistente
ORDER BY dni;
COMMIT;
