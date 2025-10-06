USE ProEvents;


INSERT INTO `ProEvents`.`Evento` (`ValorIngresso`, `CapacidadeMax`, `Tipo`, `Local`, `Situação`, `DataInicio`, `DataFim`)
VALUES 
  (40.00, 1000, 'Concerto','Estádio Municipal', 'Em Preparação', '2023-02-01', '2023-02-05'),
  (20.00, 150, 'Palestra','Teatro da Cidade', 'Concluído', '2023-03-10', '2023-03-10'),
  (30.00, 500, 'Exposição','Galeria de Arte Moderna', 'Em Andamento', '2023-04-15', '2023-04-20'),
  (25.00, 1000, 'Feira Cultural','Centro de Convenções', 'Cancelado', '2023-05-01', '2023-05-03'),
  (50.00, 200, 'Workshop','Espaço Coworking', 'Em Preparação', '2023-06-10', '2023-06-12'),
  (35.00, 400, 'Seminário','Hotel de Luxo', 'Em Andamento', '2023-07-05', '2023-07-08'),
  (45.00, 250, 'Festival de Cinema', 'Cineplex Center', 'Concluído', '2023-08-20', '2023-08-25');
  

INSERT INTO `ProEvents`.`RedesSociais` (`ID`,`Plataforma`, `Like`, `Comentário`, `Evento_ID`)
VALUES 
  (1, 'Facebook', 1500, 300, 1),
  (2, 'Instagram', 1200, 200, 1),
  (3, 'Twitter', 800, 100, 1),
  (4, 'Facebook', 700, 150, 2),
  (5, 'Instagram', 500, 80, 2),
  (6, 'TikTok', 300, 50, 2),
  (7, 'Twitter', 1000, 120, 3),
  (8, 'Instagram', 800, 90, 3),
  (9, 'TikTok', 200, 30, 3),
  (10, 'Facebook', 400, 70, 4),
  (11, 'Instagram', 300, 50, 4),
  (12, 'Twitter', 150, 20, 4),
  (13, 'Facebook', 1200, 250, 5),
  (14, 'Instagram', 1000, 180, 5),
  (15, 'TikTok', 600, 100, 5),
  (16, 'Twitter', 300, 40, 6),
  (17, 'Instagram', 200, 30, 6),
  (18, 'TikTok', 50, 10, 6),
  (19, 'Facebook', 800, 120, 7),
  (20, 'Instagram', 600, 80, 7);
  

INSERT INTO `ProEvents`.`Funcionário` (`Nome`, `Função`, `Salário`, `Rua`, `CódigoPostal`, `Localidade`)
VALUES 
('António Costa', 'Sócio Gerente', 760.00, 'Rua das Flores, 123', '1234-567', 'Lisboa'),
('Manuela Fontes', 'Sócio Gerente', 760.00, 'Rua das Flores, 123', '1234-567', 'Lisboa'),
('Sara Costa', 'Marketing Specialisxt', 760.00, 'Travessa dos Artistas, 789', '7890-123', 'Coimbra'),
('Jorge Mendes', 'Contabilista', 1250.00, 'Rua Segura, 567', '2345-678', 'Faro'),
('Ivan Kovalenko', 'Operador Indiferenciado', 760.00, 'Rua do Bairro Alto, 121', '1500-267', 'Azambuja');
  

INSERT INTO `ProEvents`.`Evento_has_Funcionário` (`Evento_ID`, `Funcionário_ID`) 
VALUES 
    (1, 1), -- Event 1 with Employee 1
    (1, 2), -- Event 1 with Employee 2
    (2, 3), -- Event 2 with Employee 3
    (2, 4), -- Event 2 with Employee 4
    (3, 5), -- Event 3 with Employee 5
    (4, 1), -- Event 4 with Employee 1
    (5, 2), -- Event 5 with Employee 2
    (6, 3), -- Event 6 with Employee 3
    (7, 4), -- Event 7 with Employee 4
    (7, 5); -- Event 7 with Employee 5
    
INSERT INTO `ProEvents`.`Funcionário_has_Gerente` (`Funcionário_Gerente`, `Funcionário_ID`)
VALUES
    (1, 3),
    (1, 4),
    (1, 5),
    (2,3),
    (2,4),
    (2,5);
    
  
INSERT INTO `ProEvents`.`Patrocinador` (`ID`, `Nome`)
VALUES
  (1, 'EventoMax Empresas'),
  (2, 'Inovação Lusitana'),
  (3, 'Porto Elite Marketing'),
  (4, 'Lisboa Expo Solutions'),
  (5, 'Serra Patrocínios'),
  (6, 'Cultura e Cores'),
  (7, 'Atlântico Investimentos'),
  (8, 'Sabor e Som Patrocínios'),
  (9, 'LusoTech Soluções'),
  (10, 'Imagem & Impacto'),
  (11, 'Elegância Produções'),
  (12, 'Maratona Energética'),
  (13, 'Tradição e Tendências'),
  (14, 'Ritmo Nacional'),
  (15, 'Estrela dos Eventos'),
  (16, 'Onda Cultural'),
  (17, 'Lusitano Luxo Patrocínios'),
  (18, 'Sinfonia Patrocínios'),
  (19, 'Gastronomia e Glamour'),
  (20, 'Ponto de Encontro Eventos');
  
-- Insert statements for Contacto associated with Patrocinador

INSERT INTO `ProEvents`.`Contacto` (`Telemóvel`, `Email`, `Animador_Código`, `Fornecedor_NIF`, `Patrocinador_ID`) VALUES
    ('912345678', 'eventomax@example.com', NULL, NULL, 1),  -- Contact for Patrocinador 1
    ('920456789', 'inovacao@example.com', NULL, NULL, 2),  -- Contact for Patrocinador 2
    ('931567890', 'portoelite@example.com', NULL, NULL, 3),  -- Contact for Patrocinador 3
    ('943278901', 'lisboaexpo@example.com', NULL, NULL, 4),  -- Contact for Patrocinador 4
    ('959589012', 'serrapatrocinios@example.com', NULL, NULL, 5),  -- Contact for Patrocinador 5
    ('961190123', 'culturaecores@example.com', NULL, NULL, 6),  -- Contact for Patrocinador 6
    ('970101234', 'atlanticoinvest@example.com', NULL, NULL, 7),  -- Contact for Patrocinador 7
    ('982212345', 'saboresom@example.com', NULL, NULL, 8),  -- Contact for Patrocinador 8
    ('993023456', 'lusotech@example.com', NULL, NULL, 9),  -- Contact for Patrocinador 9
    ('909434567', 'imagemimpacto@example.com', NULL, NULL, 10),  -- Contact for Patrocinador 10
    ('911045278', 'elegancia@example.com', NULL, NULL, 11),  -- Contact for Patrocinador 11
    ('923306789', 'maratonaenergetica@example.com', NULL, NULL, 12),  -- Contact for Patrocinador 12
    ('934337890', 'tradicaotendencias@example.com', NULL, NULL, 13),  -- Contact for Patrocinador 13
    ('945448901', 'ritmonacional@example.com', NULL, NULL, 14),  -- Contact for Patrocinador 14
    ('956559012', 'estrelaeventos@example.com', NULL, NULL, 15),  -- Contact for Patrocinador 15
    ('967660123', 'ondacultural@example.com', NULL, NULL, 16),  -- Contact for Patrocinador 16
    ('978771234', 'lusitoluxo@example.com', NULL, NULL, 17),  -- Contact for Patrocinador 17
    ('989882345', 'sinfoniapatrocinios@example.com', NULL, NULL, 18),  -- Contact for Patrocinador 18
    ('990129856', 'gastronomiaglamour@example.com', NULL, NULL, 19),  -- Contact for Patrocinador 19
    ('901212067', 'pontoencontro@example.com', NULL, NULL, 20);  -- Contact for Patrocinador 20


INSERT INTO `ProEvents`.`Fornecedor` (`NIF`, `Nome`)
VALUES
  ('139321839', 'Padrinho de Casamento'),
  ('123456789', 'Decorações Lusitana'),
  ('987654321', 'Som e Luz Equipamentos'),
  ('456789123', 'Flores do Vale'),
  ('789123456', 'Gastronomia Sabores Únicos'),
  ('234567891', 'Aluguer de Tendas Elegantes'),
  ('567891234', 'Transporte Rápido Logística'),
  ('345678912', 'Papelaria Artística'),
  ('678912345', 'Cenografia Moderna'),
  ('891234567', 'Bebidas Fina Seleção'),
  ('345678900', 'Segurança Total Eventos'),
  ('876543210', 'Tech Innovate Equipamentos'),
  ('123098765', 'Serviço de Buffet Excelência'),
  ('678900123', 'Impressões Rápidas Gráfica'),
  ('210987654', 'Mobiliário Elegante'),
  ('876543410', 'Decoração Floral Charme'),
  ('543210987', 'Catering Sabor Autêntico'),
  ('890123456', 'Audiovisual Impactante'),
  ('345678901', 'Brindes Personalizados'),
  ('654321098', 'Bebidas Premium'),
  ('123450987', 'Aluguer de Palcos e Estruturas');
  
-- Insert statements for Contacto associated with Fornecedor

INSERT INTO `ProEvents`.`Contacto` (`Telemóvel`, `Email`, `Animador_Código`, `Fornecedor_NIF`, `Patrocinador_ID`) VALUES
    ('912010678', 'padrinho@example.com', NULL, '139321839', NULL),  -- Contact for Fornecedor with NIF 139321839
    ('923011789', 'decoracoes@example.com', NULL, '123456789', NULL),  -- Contact for Fornecedor with NIF 123456789
    ('934004890', 'someluz@example.com', NULL, '987654321', NULL),  -- Contact for Fornecedor with NIF 987654321
    ('945329901', 'flores@example.com', NULL, '456789123', NULL),  -- Contact for Fornecedor with NIF 456789123
    ('956703212', 'gastronomia@example.com', NULL, '789123456', NULL),  -- Contact for Fornecedor with NIF 789123456
    ('968901233', 'aluguertendas@example.com', NULL, '234567891', NULL),  -- Contact for Fornecedor with NIF 234567891
    ('958901234', 'transporte@example.com', NULL, '567891234', NULL),  -- Contact for Fornecedor with NIF 567891234
    ('939012345', 'papelaria@example.com', NULL, '345678912', NULL),  -- Contact for Fornecedor with NIF 345678912
    ('910132056', 'cenografia@example.com', NULL, '678912345', NULL),  -- Contact for Fornecedor with NIF 678912345
    ('931234567', 'bebidas@example.com', NULL, '891234567', NULL),  -- Contact for Fornecedor with NIF 891234567
    ('932345678', 'seguranca@example.com', NULL, '345678900', NULL),  -- Contact for Fornecedor with NIF 345678900
    ('913432789', 'techinnovate@example.com', NULL, '876543210', NULL),  -- Contact for Fornecedor with NIF 876543210
    ('934519890', 'buffet@example.com', NULL, '123098765', NULL),  -- Contact for Fornecedor with NIF 123098765
    ('945600901', 'impressoras@example.com', NULL, '678900123', NULL),  -- Contact for Fornecedor with NIF 678900123
    ('956711012', 'mobiliario@example.com', NULL, '210987654', NULL),  -- Contact for Fornecedor with NIF 210987654
    ('967822123', 'decoracaofloral@example.com', NULL, '876543410', NULL),  -- Contact for Fornecedor with NIF 876543410
    ('978933234', 'catering@example.com', NULL, '543210987', NULL),  -- Contact for Fornecedor with NIF 543210987
    ('989044345', 'audiovisual@example.com', NULL, '890123456', NULL),  -- Contact for Fornecedor with NIF 890123456
    ('990155456', 'brindes@example.com', NULL, '345678901', NULL),  -- Contact for Fornecedor with NIF 345678901
    ('901234567', 'bebidaspremium@example.com', NULL, '654321098', NULL),  -- Contact for Fornecedor with NIF 654321098
    ('912545678', 'aluguerpalcos@example.com', NULL, '123450987', NULL);  -- Contact for Fornecedor with NIF 123450987


INSERT INTO `ProEvents`.`Animador` (`Código`, `Tipo`, `Nome`, `Site`) 
VALUES
(1, 'Banda', 'Rock Stars', 'http://www.rockstars.com'),
(2, 'Palestrante', 'John Speaker', 'http://www.johnspeaker.com'),
(3, 'DJ', 'DJ Groovy', 'http://www.djgroovy.com'),
(4, 'Grupo de Dança', 'Dance Fusion Crew', 'http://www.dancefusioncrew.com'),
(5, 'Companhia de Teatro', 'Theatrical Masters', 'http://www.theatricalmasters.com'),
(6, 'Mágico', 'MagicMike Illusions', 'http://www.magicmikeillusions.com'),
(7, 'Artista Circense', 'CircusWonder', 'http://www.circuswonder.com'),
(8, 'Orquestra', 'Symphony Ensemble', 'http://www.symphonyensemble.com'),
(9, 'Comediante', 'LaughMaster', 'http://www.laughmaster.com'),
(10, 'Grupo de Jazz', 'Jazz Harmony', 'http://www.jazzharmony.com'),
(11, 'Instrutor de Yoga', 'YogaZen Guru', 'http://www.yogazenguru.com'),
(12, 'Banda Cover', 'Tribute Heroes', 'http://www.tributeheroes.com'),
(13, 'Ilusionista', 'Mystic Illusions', 'http://www.mysticillusions.com'),
(14, 'Grupo de Samba', 'Samba Fever', 'http://www.sambafever.com'),
(15, 'Ator de Improviso', 'Improv King', 'http://www.improvking.com'),
(16, 'Banda Indie', 'Indie Vibes', 'http://www.indievibes.com'),
(17, 'Contador de Histórias', 'Storytelling Master', 'http://www.storytellingmaster.com'),
(18, 'Grupo de Blues', 'Blues Express', 'http://www.bluesexpress.com'),
(19, 'Dançarino de Break', 'Breakdance Dynamo', 'http://www.breakdancedynamo.com'),
(20, 'Banda de Folk', 'Folk Harmony', 'http://www.folkharmony.com'),
(21, 'Chef de Culinária', 'Gourmet Delights', 'http://www.gourmetdelights.com'),
(22, 'Aerobatic Show', 'SkyHigh Acrobatics', 'http://www.skyhighacrobatics.com'),
(23, 'Grupo de Reggae', 'Reggae Rhythms', 'http://www.reggaerhythms.com'),
(24, 'Pintor ao Vivo', 'Canvas Artistry', 'http://www.canvasartistry.com'),
(25, 'Banda de Country', 'Country Trails', 'http://www.countrytrails.com'),
(26, 'Palestrante Motivacional', 'Inspire Now', 'http://www.inspirenow.com'),
(27, 'Grupo de Flamenco', 'Flamenco Passion', 'http://www.flamencopassion.com'),
(28, 'Escultor em Areia', 'Sand Sculptor', 'http://www.sandsculptor.com'),
(29, 'Banda de Metal', 'Metal Mayhem', 'http://www.metalmayhem.com'),
(30, 'Palhaço', 'Funny Clown', 'http://www.funnyclown.com'),
(31, 'Grupo de Hip-Hop', 'Hip-Hop Hustlers', 'http://www.hiphophustlers.com'),
(32, 'Pianista Solo', 'Piano Serenade', 'http://www.pianoserenade.com'),
(33, 'Apresentador de TV', 'TV Star Host', 'http://www.tvstarhost.com'),
(34, 'Grupo de Pop', 'Pop Sensation', 'http://www.popsensation.com'),
(35, 'Dançarina do Ventre', 'Belly Dance Diva', 'http://www.bellydancediva.com'),
(36, 'Banda de Punk', 'Punk Rebels', 'http://www.punkrebels.com'),
(37, 'Astrólogo', 'Stellar Insights', 'http://www.stellarinsights.com'),
(38, 'Grupo de R&B', 'Rhythm & Blues Revival', 'http://www.rhythmandbluesrevival.com'),
(39, 'Malabarista', 'Juggling Marvel', 'http://www.jugglingmarvel.com'),
(40, 'Grupo de Pop-Rock', 'Pop-Rock Fusion', 'http://www.poprockfusion.com'),
(41, 'Artista de Graffiti', 'Graffiti Visionary', 'http://www.graffitivisionary.com'),
(42, 'Banda Acústica', 'Acoustic Harmony', 'http://www.acousticharmony.com'),
(43, 'Apresentação de Fogos de Artifício', 'Pyro Spectacle', 'http://www.pyrospectacle.com'),
(44, 'Banda de Soul', 'Soulful Groove', 'http://www.soulfulgroove.com'),
(45, 'Hula Hoop Performer', 'Hula Hoop Delight', 'http://www.hulahoopdelight.com'),
(46, 'Banda Eletrônica', 'Electronic Beats', 'http://www.electronicbeats.com'),
(47, 'Aerógrafo Artístico', 'Airbrush Artistry', 'http://www.airbrushartistry.com'),
(48, 'Grupo de Raggae', 'Reggae Vibes', 'http://www.reggaevibes.com'),
(49, 'Artista de Circo', 'Circus Arts Master', 'http://www.circusartsmaster.com'),
(50, 'Banda de Hard Rock', 'Hard Rock Heroes', 'http://www.hardrockheroes.com');

-- Insert statements for Contacto associated with Animador
-- Insert statements for Contacto associated with Animador

INSERT INTO `ProEvents`.`Contacto` (`Telemóvel`, `Email`, `Animador_Código`, `Fornecedor_NIF`, `Patrocinador_ID`) VALUES
    ('919105678', 'rockstars@example.com', 1, NULL, NULL),  -- Contact for Animador with Código 1
    ('923946789', 'johnspeaker@example.com', 2, NULL, NULL),  -- Contact for Animador with Código 2
    ('934917890', 'djgroovy@example.com', 3, NULL, NULL),  -- Contact for Animador with Código 3
    ('945018901', 'dancefusion@example.com', 4, NULL, NULL),  -- Contact for Animador with Código 4
    ('955819012', 'theatricalmasters@example.com', 5, NULL, NULL),  -- Contact for Animador with Código 5
    ('963020123', 'magicmike@example.com', 6, NULL, NULL),  -- Contact for Animador with Código 6
    ('978400234', 'circuswonder@example.com', 7, NULL, NULL),  -- Contact for Animador with Código 7
    ('989444345', 'symphonyensemble@example.com', 8, NULL, NULL),  -- Contact for Animador with Código 8
    ('990777456', 'laughmaster@example.com', 9, NULL, NULL),  -- Contact for Animador with Código 9
    ('901888567', 'jazzharmony@example.com', 10, NULL, NULL),  -- Contact for Animador with Código 10
    ('912388168', 'yogazenguru@example.com', 11, NULL, NULL),  -- Contact for Animador with Código 11
    ('923488089', 'tributeheroes@example.com', 12, NULL, NULL),  -- Contact for Animador with Código 12
    ('934501090', 'mysticillusions@example.com', 13, NULL, NULL),  -- Contact for Animador with Código 13
    ('945670941', 'sambafever@example.com', 14, NULL, NULL),  -- Contact for Animador with Código 14
    ('956789591', 'improvking@example.com', 15, NULL, NULL),  -- Contact for Animador with Código 15
    ('967890019', 'indievibes@example.com', 16, NULL, NULL),  -- Contact for Animador with Código 16
    ('978901011', 'storytellingmaster@example.com', 17, NULL, NULL),  -- Contact for Animador with Código 17
    ('989012000', 'bluesexpress@example.com', 18, NULL, NULL),  -- Contact for Animador with Código 18
    ('990123392', 'breakdancedynamo@example.com', 19, NULL, NULL),  -- Contact for Animador with Código 19
    ('901234457', 'folkharmony@example.com', 20, NULL, NULL),  -- Contact for Animador with Código 20
    ('912345555', 'gourmetdelights@example.com', 21, NULL, NULL),  -- Contact for Animador with Código 21
    ('923456666', 'skyhighacrobatics@example.com', 22, NULL, NULL),  -- Contact for Animador with Código 22
    ('934567777', 'reggaerhythms@example.com', 23, NULL, NULL),  -- Contact for Animador with Código 23
    ('945678888', 'canvasartistry@example.com', 24, NULL, NULL),  -- Contact for Animador with Código 24
    ('956781102', 'countrytrails@example.com', 25, NULL, NULL),  -- Contact for Animador with Código 25
    ('967838230', 'inspirenow@example.com', 26, NULL, NULL),  -- Contact for Animador with Código 26
    ('978321930', 'flamencopassion@example.com', 27, NULL, NULL),  -- Contact for Animador with Código 27
    ('989066943', 'sandsculptor@example.com', 28, NULL, NULL),  -- Contact for Animador with Código 28
    ('990908481', 'metalmayhem@example.com', 29, NULL, NULL),  -- Contact for Animador with Código 29
    ('905328012', 'funnyclown@example.com', 30, NULL, NULL),  -- Contact for Animador with Código 30
    ('912320549', 'hiphophustlers@example.com', 31, NULL, NULL),  -- Contact for Animador with Código 31
    ('923503295', 'pianoserenade@example.com', 32, NULL, NULL),  -- Contact for Animador with Código 32
    ('934553932', 'tvstarhost@example.com', 33, NULL, NULL),  -- Contact for Animador with Código 33
    ('943219043', 'popsensation@example.com', 34, NULL, NULL),  -- Contact for Animador with Código 34
    ('959899058', 'bellydancediva@example.com', 35, NULL, NULL),  -- Contact for Animador with Código 35
    ('965343949', 'punkrebels@example.com', 36, NULL, NULL),  -- Contact for Animador with Código 36
    ('973210321', 'stellarinsights@example.com', 37, NULL, NULL),  -- Contact for Animador with Código 37
    ('989539123', 'rhythmandbluesrevival@example.com', 38, NULL, NULL),  -- Contact for Animador with Código 38
    ('910123456', 'jugglingmarvel@example.com', 39, NULL, NULL),  -- Contact for Animador with Código 39
    ('931239938', 'poprockfusion@example.com', 40, NULL, NULL),  -- Contact for Animador with Código 40
    ('962345678', 'graffitivisionary@example.com', 41, NULL, NULL),  -- Contact for Animador with Código 41
    ('935456789', 'acousticharmony@example.com', 42, NULL, NULL),  -- Contact for Animador with Código 42
    ('930567890', 'pyrospectacle@example.com', 43, NULL, NULL),  -- Contact for Animador with Código 43
    ('939678901', 'soulfulgroove@example.com', 44, NULL, NULL),  -- Contact for Animador with Código 44
    ('938789012', 'hulahoopdelight@example.com', 45, NULL, NULL),  -- Contact for Animador with Código 45
    ('937890123', 'electronicbeats@example.com', 46, NULL, NULL),  -- Contact for Animador with Código 46
    ('936901234', 'airbrushartistry@example.com', 47, NULL, NULL),  -- Contact for Animador with Código 47
    ('935012345', 'reggaevibes@example.com', 48, NULL, NULL),  -- Contact for Animador with Código 48
    ('934123456', 'circusartsmaster@example.com', 49, NULL, NULL),  -- Contact for Animador with Código 49
    ('932234567', 'hardrockheroes@example.com', 50, NULL, NULL);  -- Contact for Animador with Código 50




-- Exemplos de contabilidade possível para cada evento
-- Concerto
INSERT INTO `ProEvents`.`Contabilidade` 
    (`Tipo`, `Descrição`, `Valor`, `Data`, `Quantidade`, `MétodoPagamento`, `Animador_Código`, `Fornecedor_NIF`, `Patrocinador_ID`, `Evento_ID`) 
VALUES
    ('Despesa', 'Pagamento da banda principal', 2000.00, '2023-02-10', 1, 'Transferência Bancária', 50, NULL, NULL, 1),
    ('Receita', 'Bilheteira', 6000.00, '2023-02-10', 150, 'Dinheiro', NULL, NULL, 1, 1),
    ('Despesa', 'Aluguer de equipamento e recinto', 2800.00, '2023-02-10', 1, 'Cartão de Crédito', NULL, '987654321',NULL, 1);


-- Palestra
INSERT INTO `ProEvents`.`Contabilidade` 
    (`Tipo`, `Descrição`, `Valor`, `Data`, `Quantidade`, `MétodoPagamento`, `Animador_Código`, `Fornecedor_NIF`, `Patrocinador_ID`, `Evento_ID`) 
VALUES
    ('Despesa', 'Honorários do Palestrante', 1000.00, '2023-03-20', 1, 'Transferência Bancária', 2, NULL, NULL, 2),
    ('Receita', 'Bilheteira', 2200.00, '2023-03-20', 110 , 'Dinheiro', NULL, NULL, 1, 2),
    ('Receita', 'Venda de livros', 300.00, '2023-03-20', 10, 'Dinheiro', NULL, NULL, 17 , 2),
    ('Despesa', 'Aluguer de recinto', 400.00, '2023-02-10', 1, 'Cartão de Crédito', NULL, '987654321',NULL, 2);


-- Exposição
INSERT INTO `ProEvents`.`Contabilidade` 
    (`Tipo`, `Descrição`, `Valor`, `Data`, `Quantidade`, `MétodoPagamento`, `Animador_Código`, `Fornecedor_NIF`, `Patrocinador_ID`, `Evento_ID`) 
VALUES
    ('Despesa', 'Montagem de estandes', 1200.00, '2023-04-05', 1, 'Transferência Bancária', NULL, '567891234', NULL, 3),
    ('Receita', 'Bilheteira', 3000.00, '2023-04-05', 100, 'Dinheiro', NULL, NULL, 1, 3),
    ('Despesa', 'Transporte de Obras de Arte', 500.00, '2023-04-05', 1, 'Cartão de Crédito', NULL, '567891234', NULL, 3);

-- Feira Cultural
INSERT INTO `ProEvents`.`Contabilidade` 
    (`Tipo`, `Descrição`, `Valor`, `Data`, `Quantidade`, `MétodoPagamento`, `Animador_Código`, `Fornecedor_NIF`, `Patrocinador_ID`, `Evento_ID`) 
VALUES
    ('Despesa', 'Locação de estandes', 800.00, '2023-05-15', 1, 'Transferência Bancária', NULL, 987654321, NULL, 4),
    ('Receita', 'Bilheteira', 12500.00, '2023-05-15', 500, 'Dinheiro', NULL, NULL, 1, 4),
    ('Despesa', 'Infraestrutura', 1200.00, '2023-05-15', 1, 'Cartão de Crédito', NULL, '210987654', NULL, 4),
    ('Despesa', 'Custos de transporte', 1500.00, '2023-05-15', 1, 'Transferência Bancária', NULL, '210987654', NULL, 4);

-- Workshop
INSERT INTO `ProEvents`.`Contabilidade` 
    (`Tipo`, `Descrição`, `Valor`, `Data`, `Quantidade`, `MétodoPagamento`, `Animador_Código`, `Fornecedor_NIF`, `Patrocinador_ID`, `Evento_ID`) 
VALUES
    ('Despesa', 'Honorários do Facilitador', 700.00, '2023-06-01', 1, 'Transferência Bancária', 28, NULL, NULL, 5),
    ('Receita', 'Taxa de Inscrição', 1500.00, '2023-06-01', 30, 'Dinheiro', NULL, NULL, 1, 5),
    ('Despesa', 'Coffee Break', 250.00, '2023-06-01', 1, 'Cartão de Crédito', NULL, '139321839', NULL, 5);

-- Seminário
INSERT INTO `ProEvents`.`Contabilidade` 
    (`Tipo`, `Descrição`, `Valor`, `Data`, `Quantidade`, `MétodoPagamento`, `Animador_Código`, `Fornecedor_NIF`, `Patrocinador_ID`, `Evento_ID`) 
VALUES
    ('Despesa', 'Honorários do Palestrante Principal', 1200.00, '2023-07-10', 1, 'Transferência Bancária', 21, NULL, NULL, 6),
    ('Receita', 'Bilheteira', 3500.00, '2023-07-10', 100, 'Dinheiro', NULL, NULL, 1, 6),
    ('Despesa', 'Equipamentos Audiovisuais', 500.00, '2023-07-10', 1, 'Cartão de Crédito', NULL, '678912345', NULL, 6);

-- Festival do Cinema
INSERT INTO `ProEvents`.`Contabilidade` 
    (`Tipo`, `Descrição`, `Valor`, `Data`, `Quantidade`, `MétodoPagamento`, `Animador_Código`, `Fornecedor_NIF`, `Patrocinador_ID`, `Evento_ID`) 
VALUES
    ('Despesa', 'Locação de Salas de Exibição', 1500.00, '2023-08-20', 1, 'Transferência Bancária', NULL, '987654321', NULL, 7),
    ('Receita', 'Bilheteira', 4500.00, '2023-08-20', 100, 'Dinheiro', NULL, NULL, 1, 7),
    ('Despesa', 'Honorários de Cineastas Convidados', 800.00, '2023-08-20', 1, 'Cartão de Crédito', 33, NULL, NULL, 7);
