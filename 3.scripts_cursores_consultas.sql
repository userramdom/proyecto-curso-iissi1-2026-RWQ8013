USE festivales;

-- ==========================================================
-- PARTE DE LAURA: CONSULTAS DE ASISTENTES, ENTRADAS, ACCESOS Y CARTELERA
-- ==========================================================

-- C1. Cartelera completa de cada festival ordenada por fecha, escenario y hora
SELECT f.nombre AS festival, a.fecha, e.nombre AS escenario, 
       ar.nombre AS artista, ar.generoMusical, a.horaInicio, a.horaFin
FROM Actuacion a
JOIN Festival f ON a.festivalId = f.festivalId
JOIN Escenario e ON a.escenarioId = e.escenarioId
JOIN Artista ar ON a.artistaId = ar.artistaId
ORDER BY a.fecha, e.nombre, a.horaInicio;

-- C2. Listado de asistentes con sus entradas adquiridas y zonas a las que tienen acceso
SELECT asis.dni, asis.nombre, asis.apellidos, ent.codigo AS codigoEntrada, 
       te.nombre AS tipoEntrada, z.nombreZona AS zonaPermitida
FROM Asistente asis
JOIN Entrada ent ON asis.dni = ent.dni
JOIN TipoEntrada te ON ent.tipoEntradaId = te.tipoEntradaId
JOIN TipoEntradaZona tez ON te.tipoEntradaId = tez.tipoEntradaId
JOIN Zona z ON tez.zonaId = z.zonaId
ORDER BY asis.apellidos, asis.nombre;

-- C3. Historial de movimientos (Check-in / Check-out) por recinto
SELECT r.nombre AS recinto, ra.fechaHora, ra.tipoMovimiento, 
       asis.dni, asis.nombre, asis.apellidos
FROM RegistroAcceso ra
JOIN Recinto r ON ra.recintoId = r.recintoId
JOIN Asistente asis ON ra.dni = asis.dni
ORDER BY ra.fechaHora DESC;

-- C4. Total de entradas vendidas e ingresos por tipo de entrada en cada festival
SELECT f.nombre AS festival, te.nombre AS tipoEntrada, 
       COUNT(ent.codigo) AS entradasVendidas, 
       COALESCE(SUM(ent.precio), 0) AS totalRecaudado
FROM Festival f
JOIN TipoEntrada te ON f.festivalId = te.festivalId
LEFT JOIN Entrada ent ON te.tipoEntradaId = ent.tipoEntradaId
GROUP BY f.festivalId, te.tipoEntradaId;

-- ==========================================================
-- PARTE DE INÉS: PAGOS, VENTAS, PATROCINIOS Y CURSOR
-- ==========================================================

-- C5. Historial cashless de cada asistente
SELECT a.dni, a.nombre, t.fechaHora,
       IF(v.transaccionId IS NULL, 'RECARGA', 'COMPRA') AS operacion,
       t.importe, rc.metodoPago, c.nombre AS comercio, a.saldo AS saldoActual
FROM TransaccionCashless t
JOIN Asistente a ON t.dni = a.dni
LEFT JOIN Venta v ON t.transaccionId = v.transaccionId
LEFT JOIN Comercio c ON v.comercioId = c.comercioId
LEFT JOIN Recarga rc ON t.transaccionId = rc.transaccionId
ORDER BY a.dni, t.fechaHora;

-- C6. Ventas de los comercios de cada recinto
SELECT r.nombre AS recinto, c.nombre AS comercio, c.tipo,
       t.fechaHora, t.importe
FROM Venta v
JOIN TransaccionCashless t ON v.transaccionId = t.transaccionId
JOIN Comercio c ON v.comercioId = c.comercioId
JOIN Recinto r ON c.recintoId = r.recintoId
ORDER BY r.nombre, t.fechaHora;

-- C7. Ingresos por comercio
SELECT r.nombre AS recinto, c.nombre AS comercio,
       COALESCE(SUM(t.importe), 0) AS ingresos
FROM Comercio c
JOIN Recinto r ON c.recintoId = r.recintoId
LEFT JOIN Venta v ON c.comercioId = v.comercioId
LEFT JOIN TransaccionCashless t ON v.transaccionId = t.transaccionId
GROUP BY c.comercioId
ORDER BY ingresos DESC;

-- C8. Ingresos por recinto
SELECT r.nombre AS recinto, COALESCE(SUM(t.importe), 0) AS ingresos
FROM Recinto r
LEFT JOIN Comercio c ON r.recintoId = c.recintoId
LEFT JOIN Venta v ON c.comercioId = v.comercioId
LEFT JOIN TransaccionCashless t ON v.transaccionId = t.transaccionId
GROUP BY r.recintoId;

-- C9. Patrocinadores y aportaciones a cada festival
SELECT f.nombre AS festival, p.nombre AS patrocinador,
       p.email, p.telefono, pt.aportacionEconomica
FROM Patrocinio pt
JOIN Festival f ON pt.festivalId = f.festivalId
JOIN Patrocinador p ON pt.patrocinadorId = p.patrocinadorId
ORDER BY f.nombre, pt.aportacionEconomica DESC;

-- C10. Total de aportaciones por festival
SELECT f.nombre AS festival,
       COALESCE(SUM(pt.aportacionEconomica), 0) AS totalAportado
FROM Festival f
LEFT JOIN Patrocinio pt ON f.festivalId = pt.festivalId
GROUP BY f.festivalId;

-- CURSOR: informe de ingresos de los comercios de un recinto
DELIMITER //
CREATE OR REPLACE PROCEDURE p_informeIngresosRecinto(IN p_recintoId INT)
BEGIN
    DECLARE v_fin BOOLEAN DEFAULT FALSE;
    DECLARE v_nombre VARCHAR(100);
    DECLARE v_ingresos DECIMAL(12,2);
    DECLARE v_total DECIMAL(12,2) DEFAULT 0;

    DECLARE c_comercios CURSOR FOR
        SELECT c.nombre, COALESCE(SUM(t.importe), 0)
        FROM Comercio c
        LEFT JOIN Venta v ON c.comercioId = v.comercioId
        LEFT JOIN TransaccionCashless t ON v.transaccionId = t.transaccionId
        WHERE c.recintoId = p_recintoId
        GROUP BY c.comercioId
        ORDER BY c.nombre;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = TRUE;

    CREATE OR REPLACE TEMPORARY TABLE InformeIngresos (
        comercio VARCHAR(100),
        ingresos DECIMAL(12,2)
    );

    OPEN c_comercios;
    bucle: LOOP
        FETCH c_comercios INTO v_nombre, v_ingresos;
        IF v_fin THEN
            LEAVE bucle;
        END IF;
        INSERT INTO InformeIngresos VALUES (v_nombre, v_ingresos);
        SET v_total = v_total + v_ingresos;
    END LOOP;
    CLOSE c_comercios;

    INSERT INTO InformeIngresos VALUES ('TOTAL RECINTO', v_total);
    SELECT * FROM InformeIngresos;
    DROP TEMPORARY TABLE InformeIngresos;
END //
DELIMITER ;

-- ==========================================================
-- PRUEBAS DE LAS FUNCIONES Y PROCEDIMIENTOS DE LAURA
-- ==========================================================

-- Prueba 1: Consultar plazas libres antes y después de un Check-in válido de Ana (DOC002)
SELECT f_plazasDisponiblesRecinto(1) AS plazasAntes;
CALL p_registrarAcceso('DOC002', 1, 'ENTRADA');
SELECT f_plazasDisponiblesRecinto(1) AS plazasDespues;

-- Prueba 2: Consultar total de entradas vendidas en el Festival Bahia Sound (ID 1)
SELECT f_entradasVendidasFestival(1) AS totalEntradasVendidas;

-- Prueba 3: Programar una actuación válida el 11 de diciembre (sin solapamiento)
CALL p_programarActuacion(1, 1, 1, '2026-12-11', '20:00:00', '21:30:00');

-- Prueba 4: Casos de error esperados (descomentar para verificar que saltan los errores)
-- CALL p_registrarAcceso('PRUEBA01', 1, 'ENTRADA'); -- Debe fallar: Lucía no tiene entrada
-- CALL p_programarActuacion(1, 1, 2, '2026-12-10', '20:30:00', '21:45:00'); -- Debe fallar: solapamiento con Grupo Horizonte

-- PRUEBAS DE INÉS
CALL p_informeIngresosRecinto(1);

-- Recarga y compra correctas: Ana gana 10 y gasta 5
SELECT saldo FROM Asistente WHERE dni = 'DOC002';
CALL p_registrarRecarga('DOC002', 10.00, 'Bizum');
CALL p_registrarVenta('DOC002', 1, 5.00);
SELECT saldo FROM Asistente WHERE dni = 'DOC002';
