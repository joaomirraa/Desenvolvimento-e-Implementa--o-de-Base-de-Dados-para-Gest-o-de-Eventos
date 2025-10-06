-- Álgebra Relacional - Código 

-- 1) Evento onde um determinado artista atuou (RM09) 
SELECT e.*
	FROM Evento as e 
INNER JOIN Contabilidade as c ON c.Evento_ID = e.ID
INNER JOIN Animador as a ON c.Animador_Codigo = a.Codigo
	WHERE a.Codigo = '50';  

-- 2) Listar todos os eventos onde um determinado fornecedor forneceu serviços (RM13) 
SELECT e.*
	FROM Evento AS e
INNER JOIN Contabilidade AS c ON c.Evento_ID = e.ID
INNER JOIN Fornecedor AS f ON c.Fornecedor_NIF = f.NIF
	WHERE f.NIF = '987654321';

-- 3) Listar todos os eventos que possuem redes sociais com mais de X likes (RM14)
SELECT e.*
	FROM Evento AS e
JOIN RedesSociais AS rs ON e.ID = rs.Evento_ID
	WHERE rs.Like > 200;

-- 4) animadores que atuaram no evento com + likes (RM15)
SELECT A.Nome AS Nome, E.ID AS ID, RS.Like
	FROM Animador AS A
JOIN Contabilidade AS C ON A.Codigo = C.Animador_Codigo
JOIN Evento AS E ON C.Evento_ID = E.ID
JOIN RedesSociais AS RS ON E.ID = RS.Evento_ID
	ORDER BY RS.Like DESC
	LIMIT 1;