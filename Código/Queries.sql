USE PROEVENTS; 

-- Calcular a receita total obtida através de diferentes métodos de pagamento.
SELECT
    MétodoPagamento,
    SUM(Valor) AS ReceitaTotal
FROM
    ProEvents.Contabilidade
GROUP BY
    MétodoPagamento;

-- Identificar os eventos que têm maior número de likes em cada plataforma de redes sociais.
SELECT
    E.ID AS EventoID,
    E.Tipo AS TipoEvento,
    RS.Plataforma,
    RS.Like
FROM
    ProEvents.Evento AS E
JOIN
    ProEvents.RedesSociais AS RS ON E.ID = RS.Evento_ID
WHERE
    (Plataforma, `Like`) IN (
        SELECT
            Plataforma,
            MAX(`Like`) AS MaxLike
        FROM
            ProEvents.RedesSociais
        GROUP BY
            Plataforma
    );
    
-- Obter quantos eventos existem de cada tipo 
SELECT
    Tipo,
    Situação,
    COUNT(*) AS Quantidade
FROM
    ProEvents.Evento
GROUP BY
    Tipo, Situação;

-- Encontrar os funcionários que são também gerentes.
SELECT
    F.Nome AS NomeFuncionário,
    F.Função,
    G.Nome AS NomeGerente
FROM
    ProEvents.Funcionário AS F
JOIN
    ProEvents.Funcionário_has_Gerente AS FG ON F.ID = FG.Funcionário_ID
JOIN
    ProEvents.Funcionário AS G ON FG.Funcionário_Gerente = G.ID;
    
-- Identificar os eventos mais rentáveis, considerando o balanço total e o valor investido.
SELECT
    E.ID AS EventoID,
    E.Tipo AS TipoEvento,
    E.BalançoTotal,
    E.ValorIngresso,
    (E.BalançoTotal - E.ValorIngresso) AS Lucro
FROM
    ProEvents.Evento AS E
ORDER BY
    Lucro DESC;

-- Obter a contagem de eventos por animador
SELECT
    A.Nome AS NomeAnimador,
    COUNT(E.ID) AS NúmeroEventos
FROM
    ProEvents.Animador AS A
JOIN
    ProEvents.Contabilidade AS C ON A.Código = C.Animador_Código
JOIN
    ProEvents.Evento AS E ON C.Evento_ID = E.ID
GROUP BY
    A.Nome;

-- Listar os fornecedores que mais contribuíram para eventos de um determinado tipo.
SELECT
    F.Nome AS NomeFornecedor,
    E.Tipo AS TipoEvento,
    SUM(C.Valor) AS TotalContribuído
FROM
    ProEvents.Fornecedor AS F
JOIN
    ProEvents.Contabilidade AS C ON F.NIF = C.Fornecedor_NIF
JOIN
    ProEvents.Evento AS E ON C.Evento_ID = E.ID
GROUP BY
    F.Nome, E.Tipo
ORDER BY
    TotalContribuído DESC;

-- Identificar a média de likes e comentários por plataforma de redes sociais em eventos.
SELECT
    RS.Plataforma,
    AVG(RS.Like) AS MédiaLikes,
    AVG(RS.Comentário) AS MédiaComentários
FROM
    ProEvents.RedesSociais AS RS
GROUP BY
    RS.Plataforma;
    
-- Listar os eventos que tiveram um balanço total positivo.
SELECT
    E.ID AS EventoID,
    E.Tipo AS TipoEvento,
    E.BalançoTotal
FROM
    ProEvents.Evento AS E
WHERE
    E.BalançoTotal > 0;

-- Encontrar o animador mais caro em termos de cachê.
SELECT
    A.Nome AS NomeAnimador,
    MAX(C.Valor) AS CachêMáximo
FROM
    ProEvents.Animador AS A
JOIN
    ProEvents.Contabilidade AS C ON A.Código = C.Animador_Código
GROUP BY
    A.Código;
    
-- Listar os eventos que ocorrerão nos próximos 30 dias, incluindo suas datas de início e término
SELECT
    E.ID AS EventoID,
    E.Tipo AS TipoEvento,
    E.DataInicio,
    E.DataFim
FROM
    ProEvents.Evento AS E
WHERE
    E.DataInicio BETWEEN '2023-01-01' AND '2023-02-01' + INTERVAL 60 DAY;










