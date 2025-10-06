USE ProEvents;
-- DROP PROCEDURE CalculateEventProfit;

-- Procedimento para determinar o lucro total de um evento 
DELIMITER //

CREATE PROCEDURE CalculateEventProfit(IN numEvento INT)
BEGIN
	DECLARE totalProfit DECIMAL(10, 2);
    
    -- Calcular o lucro total (soma de todos os valores para o Evento_ID especificado) 
    SELECT SUM(CASE WHEN Tipo = 'Receita' THEN Valor ELSE -Valor END)
    INTO totalProfit
    FROM `ProEvents`.`Contabilidade`
    WHERE Evento_ID = numEvento;
	
    SELECT totalProfit;
END //

DELIMITER ;

-- Trigger para atualizar o BalançoTotal na tabela Evento após a inserção na Contabilidade
DELIMITER //
CREATE TRIGGER updateBalançoTotal AFTER INSERT ON `Contabilidade`
FOR EACH ROW
BEGIN
    DECLARE totalReceita DECIMAL(10, 2);
    DECLARE totalDespesa DECIMAL(10, 2);
    
    -- Função que Calcular a receita total do Evento
    SELECT COALESCE(SUM(Valor), 0) INTO totalReceita
    FROM `Contabilidade`
    WHERE Evento_ID = NEW.Evento_ID AND Tipo = 'Receita';

    -- Calculate total Despesa for the Evento
    SELECT COALESCE(SUM(Valor), 0) INTO totalDespesa
    FROM `Contabilidade`
    WHERE Evento_ID = NEW.Evento_ID AND Tipo = 'Despesa';

    -- Update BalançoTotal in Evento table
    -- Atualização do BalançoTotal na Tabela Evento
    UPDATE `Evento`
    SET BalançoTotal = totalReceita - totalDespesa
    WHERE ID = NEW.Evento_ID;
END;
//
DELIMITER ;


