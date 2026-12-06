SELECT 
EV.Nombre_Evento, 
ES.Nombre_Escenario, 
AR.Nombre_Artista, 
AR.Genero_Musical, 
PR.HoraInicio, 
PR.HoraFin 
FROM PRESENTACION PR 
INNER JOIN EVENTO EV ON PR.Id_Evento = EV.Id_Evento 
INNER JOIN ESCENARIO ES ON PR.Id_Escenario = ES.Id_Escenario 
INNER JOIN ARTISTA AR ON PR.Id_Artista = AR.Id_Artista 
WHERE EV.Id_Evento = 1 
ORDER BY PR.HoraInicio ASC; 
GO 
