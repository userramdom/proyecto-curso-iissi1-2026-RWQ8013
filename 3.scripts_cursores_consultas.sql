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