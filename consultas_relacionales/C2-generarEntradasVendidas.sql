CREATE PROCEDURE SP_REPORTE_ENTRADAS_VENDIDAS
    @Id_Evento INT = NULL           
AS
BEGIN
    BEGIN TRY    
        DECLARE @Id_Evento_Actual INT;
        DECLARE @Nombre_Evento VARCHAR(100);
        DECLARE @Cantidad_Vendida INT;
        DECLARE @Ingresos DECIMAL(10,2);
        DECLARE @REPORTE TABLE
        (Id_Evento INT,
         Nombre_Evento VARCHAR(100),
         Cantidad_Entradas_Vendidas INT,
         Ingresos_Totales DECIMAL(10,2),
         Estado_Reporte VARCHAR(50));
        DECLARE CURSOR_EVENTOS CURSOR LOCAL FOR
        SELECT
            Id_Evento,
            Nombre_Evento
        FROM EVENTO
        WHERE @Id_Evento IS NULL
        OR Id_Evento = @Id_Evento

        ORDER BY Id_Evento;

        OPEN CURSOR_EVENTOS;
        FETCH NEXT FROM CURSOR_EVENTOS
        INTO @Id_Evento_Actual, @Nombre_Evento;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT
                @Cantidad_Vendida = COUNT(EN.Id_Entrada),
                @Ingresos = ISNULL(SUM(P.Monto), 0)
            FROM ZONA Z

            INNER JOIN ENTRADA EN
                ON Z.Id_Zona = EN.Id_Zona

            INNER JOIN PAGO P
                ON EN.Id_Pago = P.Id_Pago

            WHERE Z.Id_Evento = @Id_Evento_Actual
            AND EN.Estado_Entrada = 'Vendida'
            AND P.Estado_Pago = 'Aprobado';

            IF @Cantidad_Vendida > 0
            BEGIN
                INSERT INTO @REPORTE
                VALUES(@Id_Evento_Actual,@Nombre_Evento,@Cantidad_Vendida,@Ingresos,'Con entradas vendidas');
            END

            ELSE
            BEGIN
                INSERT INTO @REPORTE
                VALUES
                (@Id_Evento_Actual,@Nombre_Evento,0,'Sin entradas vendidas');
            END

            FETCH NEXT FROM CURSOR_EVENTOS
            INTO @Id_Evento_Actual, @Nombre_Evento;
        END

        CLOSE CURSOR_EVENTOS;
        DEALLOCATE CURSOR_EVENTOS;
        SELECT
            Id_Evento,
            Nombre_Evento,
            Cantidad_Entradas_Vendidas,
            Ingresos_Totales,
            Estado_Reporte
        FROM @REPORTE
        ORDER BY Id_Evento;
    END TRY

    BEGIN CATCH                                    
        IF CURSOR_STATUS('local', 'CURSOR_EVENTOS') >= 0
            CLOSE CURSOR_EVENTOS;
        IF CURSOR_STATUS('local', 'CURSOR_EVENTOS') > -3
            DEALLOCATE CURSOR_EVENTOS;
        SELECT
            ERROR_NUMBER() AS Numero_Error,
            ERROR_MESSAGE() AS Mensaje_Error;
    END CATCH
END
GO

EXEC SP_REPORTE_ENTRADAS_VENDIDAS;
GO
EXEC SP_REPORTE_ENTRADAS_VENDIDAS @Id_Evento = 1;
GO
