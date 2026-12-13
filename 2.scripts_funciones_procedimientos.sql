USE festivales;

DELIMITER //

-- ==========================================================
-- FUNCIÓN 1: Calcular plazas disponibles en un recinto
-- ==========================================================
CREATE OR REPLACE FUNCTION f_plazasDisponiblesRecinto(p_recintoId INT) 
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_aforoMax INT;
    DECLARE v_presentes INT;
    
    SELECT aforoMax, asistentesPresentes 
    INTO v_aforoMax, v_presentes
    FROM Recinto
    WHERE recintoId = p_recintoId;
    
    RETURN (v_aforoMax - v_presentes);
END //

-- ==========================================================
-- FUNCIÓN 2: Contar entradas vendidas de un festival
-- ==========================================================
CREATE OR REPLACE FUNCTION f_entradasVendidasFestival(p_festivalId INT) 
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_total INT DEFAULT 0;
    
    SELECT COUNT(*) INTO v_total
    FROM Entrada e
    JOIN TipoEntrada te ON e.tipoEntradaId = te.tipoEntradaId
    WHERE te.festivalId = p_festivalId;
    
    RETURN v_total;
END //

-- ==========================================================
-- PROCEDIMIENTO 1: Registrar acceso (Check-in / Check-out)
-- ==========================================================
CREATE OR REPLACE PROCEDURE p_registrarAcceso(
    IN p_dni VARCHAR(9),
    IN p_recintoId INT,
    IN p_tipoMovimiento VARCHAR(10) -- 'ENTRADA' o 'SALIDA'
)
BEGIN
    DECLARE v_tieneEntradaValida INT DEFAULT 0;
    DECLARE v_plazasLibres INT DEFAULT 0;

    SELECT COUNT(*) INTO v_tieneEntradaValida
    FROM Entrada e
    JOIN TipoEntrada te ON e.tipoEntradaId = te.tipoEntradaId
    JOIN Festival f ON te.festivalId = f.festivalId
    WHERE e.dni = p_dni 
      AND f.recintoId = p_recintoId 
      AND e.valida = TRUE;

    IF v_tieneEntradaValida = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El asistente no posee una entrada válida para este recinto.';
    END IF;

    IF p_tipoMovimiento = 'ENTRADA' THEN
        SET v_plazasLibres = f_plazasDisponiblesRecinto(p_recintoId);
        IF v_plazasLibres <= 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: Aforo máximo del recinto alcanzado.';
        END IF;

        UPDATE Recinto 
        SET asistentesPresentes = asistentesPresentes + 1 
        WHERE recintoId = p_recintoId;

    ELSEIF p_tipoMovimiento = 'SALIDA' THEN
        UPDATE Recinto 
        SET asistentesPresentes = GREATEST(0, asistentesPresentes - 1)
        WHERE recintoId = p_recintoId;
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Tipo de movimiento no válido (use ENTRADA o SALIDA).';
    END IF;

    INSERT INTO RegistroAcceso (fechaHora, tipoMovimiento, dni, recintoId)
    VALUES (NOW(), p_tipoMovimiento, p_dni, p_recintoId);
END //

-- ==========================================================
-- PROCEDIMIENTO 2: Programar actuación validando solapamientos
-- ==========================================================
CREATE OR REPLACE PROCEDURE p_programarActuacion(
    IN p_festivalId INT,
    IN p_escenarioId INT,
    IN p_artistaId INT,
    IN p_fecha DATE,
    IN p_horaInicio TIME,
    IN p_horaFin TIME
)
BEGIN
    DECLARE v_solapamientos INT DEFAULT 0;

    SELECT COUNT(*) INTO v_solapamientos
    FROM Actuacion
    WHERE escenarioId = p_escenarioId
      AND fecha = p_fecha
      AND (p_horaInicio < horaFin AND p_horaFin > horaInicio);

    IF v_solapamientos > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Ya existe una actuación programada en ese escenario y franja horaria.';
    END IF;

    INSERT INTO Actuacion (fecha, horaInicio, horaFin, festivalId, escenarioId, artistaId)
    VALUES (p_fecha, p_horaInicio, p_horaFin, p_festivalId, p_escenarioId, p_artistaId);
END //


-- Si el trigger rechaza la venta, se deshace también la transacción
CREATE OR REPLACE PROCEDURE p_registrarVenta(
    IN p_dni VARCHAR(9),
    IN p_comercioId INT,
    IN p_importe DECIMAL(10,2)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    INSERT INTO TransaccionCashless (fechaHora, importe, dni)
    VALUES (NOW(), p_importe, p_dni);
    INSERT INTO Venta (transaccionId, comercioId)
    VALUES (LAST_INSERT_ID(), p_comercioId);
    COMMIT;
END //

CREATE OR REPLACE PROCEDURE p_registrarRecarga(
    IN p_dni VARCHAR(9),
    IN p_importe DECIMAL(10,2),
    IN p_metodoPago VARCHAR(30)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    INSERT INTO TransaccionCashless (fechaHora, importe, dni)
    VALUES (NOW(), p_importe, p_dni);
    INSERT INTO Recarga (transaccionId, metodoPago)
    VALUES (LAST_INSERT_ID(), p_metodoPago);
    COMMIT;
END //

DELIMITER ;
