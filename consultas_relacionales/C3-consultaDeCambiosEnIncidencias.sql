CREATE TABLE HISTORIAL_INCIDENCIA
(Id_Historial INT IDENTITY(1,1) NOT NULL,           
    Id_Incidencia INT NOT NULL,                        
    Estado_Anterior VARCHAR(50) NOT NULL,              
    Estado_Nuevo VARCHAR(50) NOT NULL,                 
    Fecha_Cambio DATETIME NOT NULL,                    

    CONSTRAINT PK_HISTORIAL_INCIDENCIA
    PRIMARY KEY (Id_Historial),                        

    CONSTRAINT FK_INCIDENCIA_HISTORIAL
    FOREIGN KEY (Id_Incidencia)
    REFERENCES INCIDENCIA (Id_Incidencia))
GO


CREATE TRIGGER TR_HISTORIAL_INCIDENCIA
ON INCIDENCIA
AFTER UPDATE
AS
BEGIN
    INSERT INTO HISTORIAL_INCIDENCIA
    (Id_Incidencia,Estado_Anterior,Estado_Nuevo,Fecha_Cambio)

    SELECT
        D.Id_Incidencia,                        
        D.Estado_Incidencia,                          
        I.Estado_Incidencia,                           
        GETDATE()                                      

    FROM deleted D                                   

    INNER JOIN inserted I
        ON D.Id_Incidencia = I.Id_Incidencia           
    WHERE D.Estado_Incidencia <> I.Estado_Incidencia;  
END
GO

UPDATE INCIDENCIA
SET Estado_Incidencia = 'En Proceso'
WHERE Id_Incidencia = 1
AND Estado_Incidencia = 'Pendiente';
GO

SELECT * FROM HISTORIAL_INCIDENCIA;
GO
