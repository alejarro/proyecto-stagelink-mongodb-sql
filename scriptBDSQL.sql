CREATE TABLE ARTISTA
(
  Id_Artista     INT          NOT NULL,
  Nombre_Artista VARCHAR(50)  NOT NULL,
  Tipo_Artista   VARCHAR(100),
  Genero_Musical VARCHAR(100) NOT NULL,
  ContactoRep    VARCHAR(100) NOT NULL,
  Rider_Tecnico  VARCHAR(200) NOT NULL,
  CONSTRAINT PK_ARTISTA PRIMARY KEY (Id_Artista)
)
GO

CREATE TABLE ASISTENTE
(
  Id_Asistente       INT          NOT NULL,
  Nombre_Asistente   VARCHAR(50)  NOT NULL,
  Apellido_Asistente VARCHAR(50)  NOT NULL,
  Email              VARCHAR(50)  NOT NULL,
  Tipo_Docum         VARCHAR(100) NOT NULL,
  Num_Docum          VARCHAR(100) NOT NULL,
  Telefono           VARCHAR(20) ,
  CONSTRAINT PK_ASISTENTE PRIMARY KEY (Id_Asistente)
)
GO

CREATE TABLE ENTRADA
(
  Id_Entrada     INT          NOT NULL,
  Codigo_qr      VARCHAR(100) NOT NULL UNIQUE,
  Fecha          DATETIME     NOT NULL,
  Estado_Entrada VARCHAR(100) NOT NULL CHECK (Estado_Entrada IN('Disponible','Vendida','Utilizada','Anulada' )),
  Id_Zona        INT          NOT NULL,
  Id_Asistente   INT          NOT NULL,
  Id_Pago        INT          NOT NULL,
  CONSTRAINT PK_ENTRADA PRIMARY KEY (Id_Entrada)
)
GO

CREATE TABLE ESCENARIO
(
  Id_Escenario     INT          NOT NULL,
  Nombre_Escenario VARCHAR(100) NOT NULL,
  Capacidad        INT          NOT NULL,
  Descripcion      VARCHAR(100) NOT NULL,
  Id_Recinto       INT          NOT NULL,
  CONSTRAINT PK_ESCENARIO PRIMARY KEY (Id_Escenario)
)
GO

CREATE TABLE EVENTO
(
  Id_Evento      INT          NOT NULL,
  Nombre_Evento  VARCHAR(100) NOT NULL,
  Descripcion    VARCHAR(100) NOT NULL,
  Tipo_Evento    VARCHAR(50) NOT NULL CHECK (Tipo_Evento IN('Concierto', 'Festival', 'Obra de Teatro', 'Exposición' )),
  FecInicio      DATETIME     NOT NULL,
  FecFin         DATETIME     NOT NULL,
  Estado         VARCHAR(100) NOT NULL CHECK (Estado IN('Programado', 'En Curso', 'Cancelado', 'Finalizado')),
  Id_Organizador INT          NOT NULL,
  Id_Recinto     INT          NOT NULL,
  CONSTRAINT PK_EVENTO PRIMARY KEY (Id_Evento),
  CONSTRAINT CHK_EVENTO_FECHAS CHECK (FecFin > FecInicio),
)
GO

CREATE TABLE EVENTO_PATROCINADOR
(
  Id_Evento       INT           NOT NULL,
  Id_Patrocinador INT           NOT NULL,
  Aporte          DECIMAL(10,2) NOT NULL CHECK (Aporte>0),
  CONSTRAINT PK_EVENTO_PATROCINADOR PRIMARY KEY (Id_Evento, Id_Patrocinador),
)
GO

CREATE TABLE EVENTO_PERSONAL
(
  Id_Personal   INT          NOT NULL,
  Id_Evento     INT          NOT NULL,
  Rol           VARCHAR(100) NOT NULL,
  Area_Asignada VARCHAR(100) NOT NULL,
  CONSTRAINT PK_EVENTO_PERSONAL PRIMARY KEY (Id_Personal, Id_Evento)
)
GO

CREATE TABLE INCIDENCIA
(
  Id_Incidencia     INT          NOT NULL,
  Descripcion       VARCHAR(100) NOT NULL,
  Hora              DATETIME     NOT NULL,
  Estado_Incidencia VARCHAR(50)  NOT NULL CHECK (Estado_Incidencia IN ('Pendiente', 'En Proceso', 'Resuelto')),
  Tipo_Incidencia   VARCHAR(100) NOT NULL,
  Id_Evento         INT          NOT NULL,
  CONSTRAINT PK_INCIDENCIA PRIMARY KEY (Id_Incidencia)
)
GO

CREATE TABLE ORGANIZADOR
(
  Id_Organizador     INT          NOT NULL,
  Nombre_Organizador VARCHAR(100) NOT NULL,
  Correo             VARCHAR(50)  NOT NULL,
  Telefono           VARCHAR(20) ,
  CONSTRAINT PK_ORGANIZADOR PRIMARY KEY (Id_Organizador)
)
GO

CREATE TABLE PAGO
(
  Id_Pago      INT           NOT NULL,
  Metodo       VARCHAR(100)  NOT NULL CHECK(Metodo IN('Tarjeta de crédito/débito','Yape','Plin')),
  Fecha        DATETIME      NOT NULL,
  Monto        DECIMAL(10,2) NOT NULL CHECK (Monto > 0),
  Estado_Pago  VARCHAR(100)  NOT NULL CHECK (Estado_Pago IN('Aprobado','Pendiente','Rechazado','Cancelado')),
  Id_Asistente INT           NOT NULL,
  CONSTRAINT PK_PAGO PRIMARY KEY (Id_Pago)
)
GO

CREATE TABLE PATROCINADOR
(
  Id_Patrocinador     INT         NOT NULL,
  Nombre_Patrocinador VARCHAR(50) NOT NULL,
  Tipo                VARCHAR(50) NOT NULL,
  Email               VARCHAR(50) NOT NULL,
  Telefono            VARCHAR(20) NOT NULL,
  CONSTRAINT PK_PATROCINADOR PRIMARY KEY (Id_Patrocinador)
)
GO

CREATE TABLE PERSONAL
(
  Id_Personal     INT         NOT NULL,
  Nombre_Personal VARCHAR(50) NOT NULL,
  CONSTRAINT PK_PERSONAL PRIMARY KEY (Id_Personal)
)
GO

CREATE TABLE PRESENTACION
(
  Id_Presentacion INT      NOT NULL,
  HoraInicio      DATETIME NOT NULL,
  HoraFin         DATETIME NOT NULL,
  Id_Evento       INT      NOT NULL,
  Id_Artista      INT      NOT NULL,
  Id_Escenario    INT      NOT NULL,
  CONSTRAINT PK_PRESENTACION PRIMARY KEY (Id_Presentacion),
  CONSTRAINT CHK_HORA_PRESENTACION CHECK(HoraFin>HoraInicio)
)
GO

CREATE TABLE RECINTO
(
  Id_Recinto     INT          NOT NULL,
  Nombre_Recinto VARCHAR(100) NOT NULL,
  Direccion      VARCHAR(100) NOT NULL,
  Aforo          INT          NOT NULL CHECK (Aforo >0),
  CONSTRAINT PK_RECINTO PRIMARY KEY (Id_Recinto)
)
GO

CREATE TABLE ZONA
(
  Id_Zona     INT           NOT NULL,
  Nombre_Zona VARCHAR(50)   NOT NULL,
  Capacidad   INT           NOT NULL,
  Precio      DECIMAL(10,2) NOT NULL,
  Id_Evento   INT           NOT NULL,
  CONSTRAINT PK_ZONA PRIMARY KEY (Id_Zona)
)
GO

ALTER TABLE EVENTO
  ADD CONSTRAINT FK_ORGANIZADOR_TO_EVENTO
    FOREIGN KEY (Id_Organizador)
    REFERENCES ORGANIZADOR (Id_Organizador)
GO

ALTER TABLE EVENTO
  ADD CONSTRAINT FK_RECINTO_TO_EVENTO
    FOREIGN KEY (Id_Recinto)
    REFERENCES RECINTO (Id_Recinto)
GO

ALTER TABLE ESCENARIO
  ADD CONSTRAINT FK_RECINTO_TO_ESCENARIO
    FOREIGN KEY (Id_Recinto)
    REFERENCES RECINTO (Id_Recinto)
GO

ALTER TABLE PRESENTACION
  ADD CONSTRAINT FK_EVENTO_TO_PRESENTACION
    FOREIGN KEY (Id_Evento)
    REFERENCES EVENTO (Id_Evento)
GO

ALTER TABLE PRESENTACION
  ADD CONSTRAINT FK_ARTISTA_TO_PRESENTACION
    FOREIGN KEY (Id_Artista)
    REFERENCES ARTISTA (Id_Artista)
GO

ALTER TABLE PRESENTACION
  ADD CONSTRAINT FK_ESCENARIO_TO_PRESENTACION
    FOREIGN KEY (Id_Escenario)
    REFERENCES ESCENARIO (Id_Escenario)
GO

ALTER TABLE ZONA
  ADD CONSTRAINT FK_EVENTO_TO_ZONA
    FOREIGN KEY (Id_Evento)
    REFERENCES EVENTO (Id_Evento)
GO

ALTER TABLE ENTRADA
  ADD CONSTRAINT FK_ZONA_TO_ENTRADA
    FOREIGN KEY (Id_Zona)
    REFERENCES ZONA (Id_Zona)
GO

ALTER TABLE ENTRADA
  ADD CONSTRAINT FK_ASISTENTE_TO_ENTRADA
    FOREIGN KEY (Id_Asistente)
    REFERENCES ASISTENTE (Id_Asistente)
GO

ALTER TABLE PAGO
  ADD CONSTRAINT FK_ASISTENTE_TO_PAGO
    FOREIGN KEY (Id_Asistente)
    REFERENCES ASISTENTE (Id_Asistente)
GO

ALTER TABLE ENTRADA
  ADD CONSTRAINT FK_PAGO_TO_ENTRADA
    FOREIGN KEY (Id_Pago)
    REFERENCES PAGO (Id_Pago)
GO

ALTER TABLE EVENTO_PERSONAL
  ADD CONSTRAINT FK_PERSONAL_TO_EVENTO_PERSONAL
    FOREIGN KEY (Id_Personal)
    REFERENCES PERSONAL (Id_Personal)
GO

ALTER TABLE EVENTO_PERSONAL
  ADD CONSTRAINT FK_EVENTO_TO_EVENTO_PERSONAL
    FOREIGN KEY (Id_Evento)
    REFERENCES EVENTO (Id_Evento)
GO

ALTER TABLE INCIDENCIA
  ADD CONSTRAINT FK_EVENTO_TO_INCIDENCIA
    FOREIGN KEY (Id_Evento)
    REFERENCES EVENTO (Id_Evento)
GO

ALTER TABLE EVENTO_PATROCINADOR
  ADD CONSTRAINT FK_EVENTO_TO_EVENTO_PATROCINADOR
    FOREIGN KEY (Id_Evento)
    REFERENCES EVENTO (Id_Evento)
GO

ALTER TABLE EVENTO_PATROCINADOR
  ADD CONSTRAINT FK_PATROCINADOR_TO_EVENTO_PATROCINADOR
    FOREIGN KEY (Id_Patrocinador)
    REFERENCES PATROCINADOR (Id_Patrocinador)
GO



-- 1. ORGANIZADOR
INSERT INTO ORGANIZADOR (Id_Organizador, Nombre_Organizador, Correo, Telefono) VALUES
(1, 'Producciones Lima Live S.A.C.', 'contacto@limalive.pe', '999888777'),
(2, 'Cultura & Ritmo Eventos', 'eventos@culturaritmo.pe', '988777666');
GO

-- 2. RECINTO
INSERT INTO RECINTO (Id_Recinto, Nombre_Recinto, Direccion, Aforo) VALUES
(1, 'Anfiteatro Parque de la Exposición', 'Av. 9 de Diciembre 125, Lima', 2500),
(2, 'Arena de Lima', 'Av. Elmer Faucett s/n, San Miguel', 5000),
(3, 'Gran Teatro Nacional', 'Av. Javier Prado Este 2225, San Borja', 1500);
GO

-- 3. ESCENARIO
INSERT INTO ESCENARIO (Id_Escenario, Nombre_Escenario, Capacidad, Descripcion, Id_Recinto) VALUES
(1, 'Escenario Principal', 2500, 'Tarima principal techada con sistema de sonido lineal', 1),
(2, 'Stage Norte', 3000, 'Escenario principal para festivales masivos', 2),
(3, 'Stage Sur', 2000, 'Escenario alterno para presentaciones acústicas y DJs', 2),
(4, 'Sala Principal', 1500, 'Escenario acústico principal de gala', 3);
GO

-- 4. ARTISTA
INSERT INTO ARTISTA (Id_Artista, Nombre_Artista, Tipo_Artista, Genero_Musical, ContactoRep, Rider_Tecnico) VALUES
(1, 'Los Andes Indie', 'Agrupación', 'Indie Rock', 'Carlos Mendoza - 987654321', '16 canales consola, backline completo, 2 monitores piso'),
(2, 'Valeria Voz', 'Solista', 'Pop', 'Lucía Paredes - 912345678', '6 canales consola, 2 micrófonos condensadores, sin backline'),
(3, 'Orquesta Sabor Latino', 'Agrupación', 'Salsa', 'Miguel Torres - 945612378', '24 canales consola, sección de vientos y percusión completa'),
(4, 'Ensamble Filarmónico Lima', 'Colectivo', 'Música Clásica', 'Elena Ríos - 932165498', 'Microfonía ambiental de alta sensibilidad y piano de cola');
GO

-- 5. EVENTO
INSERT INTO EVENTO (Id_Evento, Nombre_Evento, Descripcion, Tipo_Evento, FecInicio, FecFin, Estado, Id_Organizador, Id_Recinto) VALUES
(1, 'Rock en Lima', 'Encuentro musical con bandas locales y nacionales.', 'Concierto', '2026-12-20 18:00:00', '2026-12-20 23:30:00', 'Programado', 1, 1),
(2, 'Festival de Salsa', 'Festival cultural de música tropical y urbana.', 'Festival', '2026-12-27 16:00:00', '2026-12-27 23:59:00', 'En Curso', 2, 2),
(3, 'Noche de Gala', 'Velada cultural sinfónica de cierre de temporada.', 'Concierto', '2026-12-29 19:30:00', '2026-12-29 22:30:00', 'Programado', 1, 3);
GO

-- 6. PRESENTACION
INSERT INTO PRESENTACION (Id_Presentacion, HoraInicio, HoraFin, Id_Evento, Id_Artista, Id_Escenario) VALUES
(1, '2026-12-20 18:30:00', '2026-12-20 19:30:00', 1, 2, 1),
(2, '2026-12-20 20:00:00', '2026-12-20 21:30:00', 1, 1, 1),
(3, '2026-12-27 17:00:00', '2026-12-27 18:00:00', 2, 2, 2),
(4, '2026-12-27 20:00:00', '2026-12-27 22:00:00', 2, 3, 2),
(5, '2026-12-29 20:00:00', '2026-12-29 22:00:00', 3, 4, 4);
GO

-- 7. ZONA
INSERT INTO ZONA (Id_Zona, Nombre_Zona, Capacidad, Precio, Id_Evento) VALUES
(1, 'VIP', 500, 180.00, 1),
(2, 'General', 2000, 90.00, 1),
(3, 'Preferencial', 1500, 150.00, 2),
(4, 'General', 3500, 100.00, 2),
(5, 'Platea Baja', 800, 100.00, 3);
GO

-- 8. ASISTENTE
INSERT INTO ASISTENTE (Id_Asistente, Nombre_Asistente, Apellido_Asistente, Email, Tipo_Docum, Num_Docum, Telefono) VALUES
(1, 'Ariana', 'Torrealva', 'ariana.torrealva@email.com', 'DNI', '72345678', '987111222'),
(2, 'Jordan', 'Sanchez', 'jordan.sanchez@email.com', 'DNI', '74561239', '987333444'),
(3, 'Hector', 'Collantes', 'hector.collantes@email.com', 'DNI', '71239874', '987555666'),
(4, 'Camila', 'Vargas', 'camila.vargas@email.com', 'Pasaporte', 'P9876543', '987777888');
GO

-- 9. PAGO
-- Montos calibrados para coincidir con los ingresos de SP_REPORTE_ENTRADAS_VENDIDAS (300, 400 y 100)
INSERT INTO PAGO (Id_Pago, Metodo, Fecha, Monto, Estado_Pago, Id_Asistente) VALUES
(1, 'Tarjeta de crédito/débito', '2026-12-01 10:15:00', 180.00, 'Aprobado', 1),
(2, 'Yape', '2026-12-01 14:20:00', 120.00, 'Aprobado', 2),
(3, 'Plin', '2026-12-02 16:45:00', 250.00, 'Aprobado', 1),
(4, 'Tarjeta de crédito/débito', '2026-12-02 18:10:00', 150.00, 'Aprobado', 3),
(5, 'Yape', '2026-12-03 09:30:00', 100.00, 'Aprobado', 4),
(6, 'Plin', '2026-12-03 11:00:00', 90.00, 'Aprobado', 2);
GO

-- 10. ENTRADA
-- Incluye entradas 'Vendida' para los reportes y 'Disponible' para probar SP_TRANSFERIR_ENTRADA
INSERT INTO ENTRADA (Id_Entrada, Codigo_qr, Fecha, Estado_Entrada, Id_Zona, Id_Asistente, Id_Pago) VALUES
(1, 'QR-EVT1-Z1-001', '2026-12-01 10:15:05', 'Vendida', 1, 1, 1),
(2, 'QR-EVT1-Z2-002', '2026-12-01 14:20:05', 'Vendida', 2, 2, 2),
(3, 'QR-EVT2-Z3-003', '2026-12-02 16:45:05', 'Vendida', 3, 1, 3),
(4, 'QR-EVT2-Z4-004', '2026-12-02 18:10:05', 'Vendida', 4, 3, 4),
(5, 'QR-EVT3-Z5-005', '2026-12-03 09:30:05', 'Vendida', 5, 4, 5),
(6, 'QR-EVT1-Z2-006', '2026-12-03 11:00:05', 'Disponible', 2, 2, 6);
GO

-- 11. PERSONAL
INSERT INTO PERSONAL (Id_Personal, Nombre_Personal) VALUES
(1, 'Ricardo Mendoza'),
(2, 'Valeria Salazar'),
(3, 'Diego Paredes');
GO

-- 12. EVENTO_PERSONAL
INSERT INTO EVENTO_PERSONAL (Id_Personal, Id_Evento, Rol, Area_Asignada) VALUES
(1, 1, 'Sonidista', 'Consola Escenario Principal'),
(2, 2, 'Seguridad', 'Puerta 2 - Ingreso Preferencial'),
(3, 1, 'Logística', 'Backstage y Camerinos'),
(3, 3, 'Soporte', 'Recepción Sala Principal');
GO

-- 13. INCIDENCIA
INSERT INTO INCIDENCIA (Id_Incidencia, Descripcion, Hora, Estado_Incidencia, Tipo_Incidencia, Id_Evento) VALUES
(1, 'Zumbido en monitor de escenario durante la presentación.', '2026-12-20 18:45:00', 'Pendiente', 'Fallo de sonido', 1),
(2, 'Fila lenta por validación manual de QR.', '2026-12-27 17:10:00', 'En Proceso', 'Control de acceso', 2);
GO

-- 14. PATROCINADOR
INSERT INTO PATROCINADOR (Id_Patrocinador, Nombre_Patrocinador, Tipo, Email, Telefono) VALUES
(1, 'Bebidas Andinas S.A.', 'Bebidas y Alimentos', 'auspicios@bebidasandinas.pe', '014567890'),
(2, 'AudioPro Perú', 'Equipamiento Técnico', 'contacto@audiopro.pe', '016543210'),
(3, 'Radio Urbana 95.5', 'Medios y Difusión', 'marketing@radiourbana.pe', '017894561');
GO

-- 15. EVENTO_PATROCINADOR
INSERT INTO EVENTO_PATROCINADOR (Id_Evento, Id_Patrocinador, Aporte) VALUES
(1, 1, 2500.00),
(1, 2, 1500.00),
(2, 1, 3500.00),
(2, 3, 1200.00),
(3, 3, 800.00);
GO



