-- Vista geral sobre os funcionários associados a um evento 
DROP VIEW Vista_FuncionariosEvento;

CREATE VIEW Vista_FuncionariosEvento AS
SELECT
    E.ID AS EventoID,
    F.Nome,
    F.Função
FROM
    ProEvents.Evento AS E
JOIN
    ProEvents.evento_has_funcionário AS EF ON E.ID = EF.Evento_ID
JOIN
    ProEvents.Funcionário AS F ON EF.Funcionário_ID = F.ID;

SELECT * 
	FROM Vista_FuncionariosEvento
    ORDER BY EventoID; 
    
-- Vista da Sara Costa, filha do Sr. Antõnio que trata das Redes Sociais dos Eventos     
DROP VIEW Vista_SaraCosta;
    
CREATE VIEW Vista_SaraCosta AS
SELECT
    E.ID AS EventoID,
    E.DataInicio,
    E.DataFim,
    E.Local,
    E.CapacidadeMax AS Lotação,
    E.ValorIngresso,
    E.Tipo,
    RS.Plataforma,
    RS.Like,
    RS.Comentário
FROM
    ProEvents.Evento AS E
JOIN
    ProEvents.RedesSociais AS RS ON E.ID = RS.Evento_ID
JOIN
    ProEvents.Evento_has_Funcionário AS EF ON E.ID = EF.Evento_ID
JOIN
    ProEvents.Funcionário AS F ON EF.Funcionário_ID = F.ID
WHERE
    F.Nome = 'Sara Costa' AND F.Função = 'Marketing Specialisxt';
    
SELECT * 
	FROM Vista_SaraCosta; 

-- Vista do contabilista Jorge Mendes, com informações financeiras associadas a um Evento
DROP VIEW Vista_ContabilidadeEvento; 

CREATE VIEW Vista_Contabilista_JorgeMendes AS
SELECT
    E.ID AS EventoID,
    C.Código AS ContabilidadeID,
    C.Tipo,
    C.Descrição,
    C.Valor,
    C.Data,
    C.Quantidade,
    C.MétodoPagamento
FROM
    ProEvents.Evento AS E
JOIN
    ProEvents.Contabilidade AS C ON E.ID = C.Evento_ID;

SELECT * 
	FROM Vista_Contabilista_JorgeMendes;
    
-- Vista para os eventos que estão em andamento
DROP VIEW Vista_EventosEmAndamento; 

CREATE VIEW Vista_EventosEmAndamento AS
SELECT
    ID AS EventoID,
    DataInicio,
    DataFim,
    Local
FROM
    ProEvents.Evento
WHERE
    Situação = 'Em Andamento';

SELECT *
	FROM Vista_EventosEmAndamento; 

-- Vista para os animadores que participaram em eventos 
DROP VIEW Vista_AnimadoresEventos; 

CREATE VIEW Vista_AnimadoresEventos AS
SELECT
    A.Código AS AnimadorCodigo,
    A.Nome AS NomeAnimador,
    A.Tipo,
    E.ID AS EventoID
FROM
    ProEvents.Animador AS A
JOIN
    ProEvents.Contabilidade AS C ON A.Código = C.Animador_Código
JOIN
    ProEvents.Evento AS E ON C.Evento_ID = E.ID;

SELECT * 
	FROM Vista_AnimadoresEventos; 

-- Vista para ver os resumos financeiros dos eventos 
DROP VIEW Vista_ResumoFinanceiroEventos; 

CREATE VIEW Vista_ResumoFinanceiroEventos AS
SELECT
    E.ID AS EventoID,
    E.DataInicio,
    E.DataFim,
    E.Tipo,
    SUM(C.Valor) AS CustoTotal,
    E.BalançoTotal AS ReceitaTotal,
    (E.BalançoTotal - SUM(C.Valor)) AS LucroLíquido
FROM
    ProEvents.Evento AS E
JOIN
    ProEvents.Contabilidade AS C ON E.ID = C.Evento_ID
GROUP BY
    E.ID;

SELECT *
	FROM Vista_ResumoFinanceiroEventos; 

-- Vista que fornece uma análise das Redes Sociais por plataforma 
DROP VIEW Vista_AnaliseRedesSociais; 

CREATE VIEW Vista_AnaliseRedesSociais AS
SELECT
    RS.Plataforma,
    SUM(RS.Like) AS TotalLikes,
    SUM(RS.Comentário) AS TotalComentarios
FROM
    ProEvents.RedesSociais AS RS
GROUP BY
    RS.Plataforma;
    
SELECT * 
	FROM Vista_AnaliseRedesSociais; 
