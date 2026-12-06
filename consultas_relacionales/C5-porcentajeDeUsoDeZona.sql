CREATE FUNCTION FN_PORCENTAJE_OCUPACION_ZONA (@Id_Zona INT) 
RETURNS DECIMAL(5,2) 
AS 
BEGIN 
DECLARE @Capacidad INT; 
DECLARE @Ocupadas INT; 
DECLARE @Porcentaje DECIMAL(5,2) = 0.00; 
SELECT @Capacidad = Capacidad 
FROM ZONA 
WHERE Id_Zona = @Id_Zona; 
SELECT @Ocupadas = COUNT(*) 
FROM ENTRADA 
WHERE Id_Zona = @Id_Zona 
AND Estado_Entrada IN ('Vendida', 'Utilizada'); 
IF @Capacidad > 0 
SET @Porcentaje = (CAST(@Ocupadas AS DECIMAL(10,2)) / CAST(@Capacidad AS DECIMAL(10,2))) * 100; 
RETURN @Porcentaje;
END; 
GO
