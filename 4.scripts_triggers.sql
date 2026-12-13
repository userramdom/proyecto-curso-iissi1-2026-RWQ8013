USE festivales;

DELIMITER //

-- R.N.03, R.N.05 y R.N.06: validar el movimiento antes de registrarlo
CREATE OR REPLACE TRIGGER trg_registro_validar
BEFORE INSERT ON RegistroAcceso
FOR EACH ROW
BEGIN
    DECLARE v_ultimo VARCHAR(10);
    DECLARE v_entradas INT;
    DECLARE v_libres INT;

    SET v_ultimo = (SELECT tipoMovimiento FROM RegistroAcceso
                    WHERE dni = NEW.dni AND recintoId = NEW.recintoId
                    ORDER BY fechaHora DESC, registroAccesoId DESC
                    LIMIT 1);

    IF NEW.tipoMovimiento = 'ENTRADA' THEN
        IF v_ultimo = 'ENTRADA' THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.05: el asistente ya está dentro del recinto';
        END IF;

        SELECT COUNT(*) INTO v_entradas
        FROM Entrada e
        JOIN TipoEntrada te ON e.tipoEntradaId = te.tipoEntradaId
        JOIN Festival f ON te.festivalId = f.festivalId
        WHERE e.dni = NEW.dni AND e.valida = TRUE
          AND f.recintoId = NEW.recintoId
          AND e.fechaEvento = DATE(NEW.fechaHora);

        IF v_entradas = 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.03: no hay entrada válida para este recinto y fecha';
        END IF;

        SELECT aforoMax - asistentesPresentes INTO v_libres
        FROM Recinto WHERE recintoId = NEW.recintoId;

        IF v_libres <= 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.06: aforo máximo alcanzado';
        END IF;
    ELSEIF NEW.tipoMovimiento = 'SALIDA' AND IFNULL(v_ultimo, 'SALIDA') <> 'ENTRADA' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.05: el asistente no está dentro del recinto';
    END IF;
END //

-- R.N.05 y R.N.06: actualizar el número de presentes
CREATE OR REPLACE TRIGGER trg_registro_aforo
AFTER INSERT ON RegistroAcceso
FOR EACH ROW
BEGIN
    UPDATE Recinto
    SET asistentesPresentes = asistentesPresentes
        + IF(NEW.tipoMovimiento = 'ENTRADA', 1, -1)
    WHERE recintoId = NEW.recintoId;
END //

-- R.N.10 (stock) y R.N.03 (fecha de la entrada dentro del festival)
CREATE OR REPLACE TRIGGER trg_entrada_validar
BEFORE INSERT ON Entrada
FOR EACH ROW
BEGIN
    DECLARE v_stock INT;
    DECLARE v_vendidas INT;
    DECLARE v_inicio DATE;
    DECLARE v_fin DATE;

    SELECT te.stockMaximo, f.fechaInicio, f.fechaFin
    INTO v_stock, v_inicio, v_fin
    FROM TipoEntrada te
    JOIN Festival f ON te.festivalId = f.festivalId
    WHERE te.tipoEntradaId = NEW.tipoEntradaId;

    SELECT COUNT(*) INTO v_vendidas
    FROM Entrada WHERE tipoEntradaId = NEW.tipoEntradaId;

    IF v_vendidas >= v_stock THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.10: no quedan entradas de este tipo';
    END IF;

    IF NEW.fechaEvento NOT BETWEEN v_inicio AND v_fin THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.03: la fecha no pertenece al festival';
    END IF;
END //

-- R.N.07 y restricción de solapamiento de un artista
CREATE OR REPLACE TRIGGER trg_actuacion_validar
BEFORE INSERT ON Actuacion
FOR EACH ROW
BEGIN
    DECLARE v_recinto INT;

    SELECT recintoId INTO v_recinto
    FROM Festival WHERE festivalId = NEW.festivalId;

    IF EXISTS (SELECT 1 FROM Actuacion a
               JOIN Festival f ON a.festivalId = f.festivalId
               WHERE a.artistaId = NEW.artistaId
                 AND a.fecha = NEW.fecha
                 AND f.recintoId <> v_recinto) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.07: el artista actúa ese día en otro lugar';
    END IF;

    IF EXISTS (SELECT 1 FROM Actuacion
               WHERE artistaId = NEW.artistaId
                 AND fecha = NEW.fecha
                 AND NEW.horaInicio < horaFin
                 AND NEW.horaFin > horaInicio) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El artista ya tiene una actuación en ese horario';
    END IF;
END //

-- R.N.08: saldo suficiente antes de una venta
CREATE OR REPLACE TRIGGER trg_venta_validar
BEFORE INSERT ON Venta
FOR EACH ROW
BEGIN
    DECLARE v_importe DECIMAL(10,2);
    DECLARE v_saldo DECIMAL(10,2);

    IF EXISTS (SELECT 1 FROM Recarga WHERE transaccionId = NEW.transaccionId) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La transacción ya es una recarga';
    END IF;

    SELECT t.importe, a.saldo INTO v_importe, v_saldo
    FROM TransaccionCashless t
    JOIN Asistente a ON t.dni = a.dni
    WHERE t.transaccionId = NEW.transaccionId;

    IF v_saldo < v_importe THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.08: saldo insuficiente';
    END IF;
END //

-- R.N.09: una venta resta saldo
CREATE OR REPLACE TRIGGER trg_venta_saldo
AFTER INSERT ON Venta
FOR EACH ROW
BEGIN
    UPDATE Asistente a
    JOIN TransaccionCashless t ON t.dni = a.dni
    SET a.saldo = a.saldo - t.importe
    WHERE t.transaccionId = NEW.transaccionId;
END //

CREATE OR REPLACE TRIGGER trg_recarga_validar
BEFORE INSERT ON Recarga
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Venta WHERE transaccionId = NEW.transaccionId) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La transacción ya es una venta';
    END IF;
END //

-- R.N.09: una recarga suma saldo
CREATE OR REPLACE TRIGGER trg_recarga_saldo
AFTER INSERT ON Recarga
FOR EACH ROW
BEGIN
    UPDATE Asistente a
    JOIN TransaccionCashless t ON t.dni = a.dni
    SET a.saldo = a.saldo + t.importe
    WHERE t.transaccionId = NEW.transaccionId;
END //

DELIMITER ;
