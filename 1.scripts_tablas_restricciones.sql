USE festivales;

CREATE TABLE Asistente (
    dni VARCHAR(9) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    edad INT NOT NULL,
    codigoPulsera VARCHAR(30),
    metodoPago VARCHAR(30),
    saldo DECIMAL(10,2) NOT NULL DEFAULT 0,
    CONSTRAINT chk_asistente_edad CHECK (edad >= 18),
    CONSTRAINT chk_asistente_saldo CHECK (saldo >= 0)
);

CREATE TABLE Recinto (
    recintoId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ubicacionRec VARCHAR(200) NOT NULL,
    aforoMax INT NOT NULL,
    asistentesPresentes INT NOT NULL DEFAULT 0,
    CONSTRAINT chk_recinto_aforo CHECK (aforoMax > 0),
    CONSTRAINT chk_recinto_presentes CHECK (
        asistentesPresentes >= 0
        AND asistentesPresentes <= aforoMax
    )
);

CREATE TABLE Zona (
    zonaId INT AUTO_INCREMENT PRIMARY KEY,
    nombreZona VARCHAR(100) NOT NULL,
    capacidad INT NOT NULL,
    recintoId INT NOT NULL,
    CONSTRAINT chk_zona_capacidad CHECK (capacidad > 0),
    CONSTRAINT fk_zona_recinto FOREIGN KEY (recintoId)
        REFERENCES Recinto(recintoId)
);

CREATE TABLE Escenario (
    escenarioId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    capacidad INT NOT NULL,
    zonaId INT NOT NULL,
    CONSTRAINT chk_escenario_capacidad CHECK (capacidad > 0),
    CONSTRAINT fk_escenario_zona FOREIGN KEY (zonaId)
        REFERENCES Zona(zonaId)
);

CREATE TABLE Festival (
    festivalId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    fechaInicio DATE NOT NULL,
    fechaFin DATE NOT NULL,
    recintoId INT NOT NULL,
    CONSTRAINT chk_festival_fechas
        CHECK (fechaInicio <= fechaFin),
    CONSTRAINT fk_festival_recinto
        FOREIGN KEY (recintoId)
        REFERENCES Recinto(recintoId)
);

CREATE TABLE TipoEntrada (
    tipoEntradaId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stockMaximo INT NOT NULL,
    festivalId INT NOT NULL,
    CONSTRAINT fk_tipoentrada_festival FOREIGN KEY (festivalId)
    REFERENCES Festival(festivalId),
    CONSTRAINT chk_tipoentrada_precio CHECK (precio >= 0),
    CONSTRAINT chk_tipoentrada_stock CHECK (stockMaximo >= 0)
);

CREATE TABLE Entrada (
    codigo VARCHAR(30) PRIMARY KEY,
    precio DECIMAL(10,2) NOT NULL,
    fechaEvento DATE NOT NULL,
    valida BOOLEAN NOT NULL DEFAULT TRUE,
    dni VARCHAR(9) NOT NULL,
    tipoEntradaId INT NOT NULL,
    CONSTRAINT chk_entrada_precio CHECK (precio >= 0),
    CONSTRAINT chk_entrada_valida CHECK (valida IN (0, 1)),
    CONSTRAINT fk_entrada_asistente FOREIGN KEY (dni)
        REFERENCES Asistente(dni),
    CONSTRAINT fk_entrada_tipo FOREIGN KEY (tipoEntradaId)
        REFERENCES TipoEntrada(tipoEntradaId)
);

CREATE TABLE TipoEntradaZona (
    tipoEntradaZonaId INT AUTO_INCREMENT PRIMARY KEY,
    tipoEntradaId INT NOT NULL,
    zonaId INT NOT NULL,
    CONSTRAINT uq_tipoentrada_zona UNIQUE (tipoEntradaId, zonaId),
    CONSTRAINT fk_tipozona_tipo FOREIGN KEY (tipoEntradaId)
        REFERENCES TipoEntrada(tipoEntradaId),
    CONSTRAINT fk_tipozona_zona FOREIGN KEY (zonaId)
        REFERENCES Zona(zonaId)
);

CREATE TABLE RegistroAcceso (
    registroAccesoId INT AUTO_INCREMENT PRIMARY KEY,
    fechaHora DATETIME NOT NULL,
    tipoMovimiento VARCHAR(10) NOT NULL,
    dni VARCHAR(9) NOT NULL,
    recintoId INT NOT NULL,
    CONSTRAINT chk_registro_movimiento CHECK (
        tipoMovimiento IN ('ENTRADA', 'SALIDA')
    ),
    CONSTRAINT fk_registro_asistente FOREIGN KEY (dni)
        REFERENCES Asistente(dni),
    CONSTRAINT fk_registro_recinto FOREIGN KEY (recintoId)
        REFERENCES Recinto(recintoId)
);

CREATE TABLE Patrocinador (
    patrocinadorId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE Patrocinio (
    festivalId INT NOT NULL,
    patrocinadorId INT NOT NULL,
    aportacionEconomica DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (festivalId, patrocinadorId),
    CONSTRAINT fk_patrocinio_festival
        FOREIGN KEY (festivalId)
        REFERENCES Festival(festivalId),
    CONSTRAINT fk_patrocinio_patrocinador
        FOREIGN KEY (patrocinadorId)
        REFERENCES Patrocinador(patrocinadorId),
    CONSTRAINT chk_patrocinio_aportacion
        CHECK (aportacionEconomica >= 0)
);

CREATE TABLE Artista (
    artistaId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    generoMusical VARCHAR(50) NOT NULL
);

CREATE TABLE Actuacion (
    actuacionId INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    horaInicio TIME NOT NULL,
    horaFin TIME NOT NULL,
    festivalId INT NOT NULL,
    escenarioId INT NOT NULL,
    artistaId INT NOT NULL,
    CONSTRAINT fk_actuacion_festival
        FOREIGN KEY (festivalId)
        REFERENCES Festival(festivalId),
    CONSTRAINT fk_actuacion_escenario
        FOREIGN KEY (escenarioId)
        REFERENCES Escenario(escenarioId),
    CONSTRAINT fk_actuacion_artista
        FOREIGN KEY (artistaId)
        REFERENCES Artista(artistaId),
    CONSTRAINT chk_actuacion_horas
        CHECK (horaInicio < horaFin)
);

CREATE TABLE Comercio (
    comercioId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    recintoId INT NOT NULL,
    CONSTRAINT fk_comercio_recinto
        FOREIGN KEY (recintoId)
        REFERENCES Recinto(recintoId)
);

CREATE TABLE TransaccionCashless (
    transaccionId INT AUTO_INCREMENT PRIMARY KEY,
    fechaHora DATETIME NOT NULL,
    importe DECIMAL(10,2) NOT NULL,
    dni VARCHAR(9) NOT NULL,
    CONSTRAINT fk_transaccion_asistente
        FOREIGN KEY (dni)
        REFERENCES Asistente(dni),
    CONSTRAINT chk_transaccion_importe
        CHECK (importe > 0)
);

CREATE TABLE Venta (
    transaccionId INT PRIMARY KEY,
    comercioId INT NOT NULL,
    CONSTRAINT fk_venta_transaccion
        FOREIGN KEY (transaccionId)
        REFERENCES TransaccionCashless(transaccionId),
    CONSTRAINT fk_venta_comercio
        FOREIGN KEY (comercioId)
        REFERENCES Comercio(comercioId)
);

CREATE TABLE Recarga (
    transaccionId INT PRIMARY KEY,
    metodoPago VARCHAR(30) NOT NULL,
    CONSTRAINT fk_recarga_transaccion
        FOREIGN KEY (transaccionId)
        REFERENCES TransaccionCashless(transaccionId)
);




