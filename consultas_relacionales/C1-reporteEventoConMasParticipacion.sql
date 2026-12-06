SELECT
    EV.Id_Evento,                                    
    EV.Nombre_Evento,                        
    COUNT(DISTINCT PR.Id_Artista) AS Cantidad_Artistas 

FROM EVENTO EV                           

INNER JOIN PRESENTACION PR                 
    ON EV.Id_Evento = PR.Id_Evento             

GROUP BY
    EV.Id_Evento,                               
    EV.Nombre_Evento     

HAVING COUNT(DISTINCT PR.Id_Artista) > (SELECT AVG(CONVERT(DECIMAL(10,2), REPORTE.Cantidad_Artistas))
    FROM
    (SELECT COUNT(DISTINCT P.Id_Artista) AS Cantidad_Artistas
        FROM PRESENTACION P
        GROUP BY P.Id_Evento
    ) AS REPORTE)

ORDER BY Cantidad_Artistas DESC;                    
GO
