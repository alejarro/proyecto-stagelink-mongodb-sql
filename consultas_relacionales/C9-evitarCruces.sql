CREATE TRIGGER TR_VALIDAR_CRUCE_PRESENTACION
ON PRESENTACION
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM PRESENTACION P
        INNER JOIN inserted I ON P.Id_Escenario = I.Id_Escenario
        WHERE P.Id_Presentacion <> I.Id_Presentacion
          AND (I.HoraInicio < P.HoraFin AND I.HoraFin > P.HoraInicio)
    )
    BEGIN
        RAISERROR('Error: Existe superposición de horarios en el escenario seleccionado.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;
GO
