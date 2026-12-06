SELECT 
EV.Id_Evento, 
EV.Nombre_Evento, 
PA.Nombre_Patrocinador, 
PA.Tipo AS Tipo_Patrocinador, 
EP.Aporte 
FROM EVENTO_PATROCINADOR EP 
INNER JOIN EVENTO EV ON EP.Id_Evento = EV.Id_Evento 
INNER JOIN PATROCINADOR PA ON EP.Id_Patrocinador = PA.Id_Patrocinador 
WHERE EP.Aporte >= 500.00 
ORDER BY EV.Id_Evento, EP.Aporte DESC; 
GO 
