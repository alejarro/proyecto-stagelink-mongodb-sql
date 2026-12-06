BEGIN TRY
    SELECT 
        EV.Nombre_Evento,
        Z.Nombre_Zona,
        Z.Precio,
        dbo.FN_PORCENTAJE_OCUPACION_ZONA(Z.Id_Zona) AS Porcentaje_Ocupacion,
        ISNULL(SUM(P.Monto), 0) AS Recaudacion_Total
    FROM ZONA Z
    INNER JOIN EVENTO EV ON Z.Id_Evento = EV.Id_Evento
    LEFT JOIN ENTRADA EN ON Z.Id_Zona = EN.Id_Zona AND EN.Estado_Entrada IN ('Vendida', 'Utilizada')
    LEFT JOIN PAGO P ON EN.Id_Pago = P.Id_Pago AND P.Estado_Pago = 'Aprobado'
    GROUP BY EV.Nombre_Evento, Z.Id_Zona, Z.Nombre_Zona, Z.Precio
    HAVING ISNULL(SUM(P.Monto), 0) > (
        SELECT AVG(Total_Zona)
        FROM (
            SELECT ISNULL(SUM(P2.Monto), 0) AS Total_Zona
            FROM ZONA Z2
            LEFT JOIN ENTRADA EN2 ON Z2.Id_Zona = EN2.Id_Zona AND EN2.Estado_Entrada IN ('Vendida', 'Utilizada')
            LEFT JOIN PAGO P2 ON EN2.Id_Pago = P2.Id_Pago AND P2.Estado_Pago = 'Aprobado'
            GROUP BY Z2.Id_Zona
        ) AS SubPromedio
    )
    ORDER BY Recaudacion_Total DESC;
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrorNumero, ERROR_MESSAGE() AS ErrorMensaje;
END CATCH;
GO
