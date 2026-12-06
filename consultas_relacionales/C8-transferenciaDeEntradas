CREATE PROCEDURE SP_TRANSFERIR_ENTRADA
    @Id_Entrada INT,
    @Nuevo_Id_Asistente INT
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @Estado_Actual VARCHAR(100);
        SELECT @Estado_Actual = Estado_Entrada 
        FROM ENTRADA 
        WHERE Id_Entrada = @Id_Entrada;

        IF @Estado_Actual IS NULL
        BEGIN
            RAISERROR('La entrada especificada no existe.', 16, 1);
        END
        ELSE IF @Estado_Actual <> 'Disponible'
        BEGIN
            RAISERROR('Solo se pueden transferir entradas en estado Disponible.', 16, 1);
        END
        ELSE
        BEGIN
            UPDATE ENTRADA
            SET Id_Asistente = @Nuevo_Id_Asistente,
                Codigo_qr = CONCAT('QR-TRF-', @Id_Entrada, '-', @Nuevo_Id_Asistente, '-', FORMAT(GETDATE(), 'yyyyMMddHHmmss'))
            WHERE Id_Entrada = @Id_Entrada;

            COMMIT TRANSACTION;
            SELECT 'Transferencia realizada con éxito' AS Resultado, Codigo_qr AS Nuevo_QR
            FROM ENTRADA WHERE Id_Entrada = @Id_Entrada;
        END
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        SELECT ERROR_NUMBER() AS Numero_Error, ERROR_MESSAGE() AS Mensaje_Error;
    END CATCH
END;
GO

