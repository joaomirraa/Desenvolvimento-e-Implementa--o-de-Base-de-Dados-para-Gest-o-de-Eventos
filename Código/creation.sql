-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- DROP DATABASE ProEvents;
CREATE SCHEMA IF NOT EXISTS `ProEvents` DEFAULT CHARACTER SET utf8;
USE `ProEvents`;
-- -----------------------------------------------------
-- Table `ProEvents`.`Evento`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProEvents`.`Evento` (
  `ID` INT NOT NULL AUTO_INCREMENT,
  `ValorIngresso` DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  `CapacidadeMax` INT NOT NULL DEFAULT 0,
  `Tipo` VARCHAR(100) NOT NULL,
  `BalançoTotal` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `Local` VARCHAR(100) NOT NULL,
  `Situação` VARCHAR(25) NOT NULL DEFAULT 'Em Preparação',
  `DataInicio` DATE,
  `DataFim` DATE,
  PRIMARY KEY (`ID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Funcionário`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProEvents`.`Funcionário` (
  `ID` INT NOT NULL AUTO_INCREMENT,
  `Nome` VARCHAR(100) NOT NULL,
  `Função` VARCHAR(50) NOT NULL,
  `Salário` DECIMAL(8,2) NOT NULL,
  `Rua` VARCHAR(100) NOT NULL,
  `CódigoPostal` CHAR(8) NOT NULL,
  `Localidade` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`ID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProEvents`.`RedesSociais`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProEvents`.`RedesSociais` (
  `ID` INT NOT NULL,
  `Plataforma` VARCHAR(25) NOT NULL,
  `Like` INT NOT NULL DEFAULT 0,
  `Comentário` INT NOT NULL DEFAULT 0,
  `Evento_ID` INT NOT NULL,
  PRIMARY KEY (`ID`),
  CONSTRAINT `fk_RedesSociais_Evento1`
    FOREIGN KEY (`Evento_ID`)
    REFERENCES `ProEvents`.`Evento` (`ID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Animador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProEvents`.`Animador` (
  `Código` INT NOT NULL AUTO_INCREMENT,
  `Tipo` VARCHAR(50) NOT NULL,
  `Nome` VARCHAR(100) NOT NULL,
  `Site` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`Código`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Fornecedor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProEvents`.`Fornecedor` (
  `NIF` VARCHAR(50) NOT NULL,
  `Nome` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`NIF`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Patrocinador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProEvents`.`Patrocinador` (
  `ID` INT NOT NULL,
  `Nome` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`ID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProEvents`.`Contabilidade`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProEvents`.`Contabilidade` (
  `Código` INT NOT NULL auto_increment,
  `Tipo` VARCHAR(25) NOT NULL,
  `Descrição` VARCHAR(200) NOT NULL DEFAULT "",
  `Valor` DECIMAL(8,2) NOT NULL,
  `Data` DATE NOT NULL,
  `Quantidade` INT NOT NULL DEFAULT 1,
  `MétodoPagamento` VARCHAR(50) NOT NULL,
  `Animador_Código` INT,
  `Fornecedor_NIF` VARCHAR(50),
  `Patrocinador_ID` INT,
  `Evento_ID` INT NOT NULL,
  PRIMARY KEY (`Código`),
  CONSTRAINT `fk_Contabilidade_Animador`
    FOREIGN KEY (`Animador_Código`)
    REFERENCES `ProEvents`.`Animador` (`Código`),
  CONSTRAINT `fk_Contabilidade_Fornecedor1`
    FOREIGN KEY (`Fornecedor_NIF`)
    REFERENCES `ProEvents`.`Fornecedor` (`NIF`),
  CONSTRAINT `fk_Contabilidade_Patrocinador1`
    FOREIGN KEY (`Patrocinador_ID`)
    REFERENCES `ProEvents`.`Patrocinador` (`ID`),
  CONSTRAINT `fk_Contabilidade_Evento1`
    FOREIGN KEY (`Evento_ID`)
    REFERENCES `ProEvents`.`Evento` (`ID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProEvents`.`Contacto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProEvents`.`Contacto` (
  `Telemóvel` VARCHAR(9) NOT NULL,
  `Email` VARCHAR(50) NULL,
  `Animador_Código` INT,
  `Fornecedor_NIF` VARCHAR(50),
  `Patrocinador_ID` INT,
  PRIMARY KEY (`Telemóvel`),
  CONSTRAINT `fk_Contacto_Animador1`
    FOREIGN KEY (`Animador_Código`)
    REFERENCES `ProEvents`.`Animador` (`Código`),
  CONSTRAINT `fk_Contacto_Fornecedor1`
    FOREIGN KEY (`Fornecedor_NIF`)
    REFERENCES `ProEvents`.`Fornecedor` (`NIF`),
  CONSTRAINT `fk_Contacto_Patrocinador1`
    FOREIGN KEY (`Patrocinador_ID`)
    REFERENCES `ProEvents`.`Patrocinador` (`ID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProEvents`.`Evento_has_Funcionário`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProEvents`.`Evento_has_Funcionário` (
  `Evento_ID` INT NOT NULL,
  `Funcionário_ID` INT NOT NULL,
  PRIMARY KEY (`Evento_ID`, `Funcionário_ID`),
  CONSTRAINT `fk_Evento_has_Funcionário_Evento1`
    FOREIGN KEY (`Evento_ID`)
    REFERENCES `ProEvents`.`Evento` (`ID`),
  CONSTRAINT `fk_Evento_has_Funcionário_Funcionário1`
    FOREIGN KEY (`Funcionário_ID`)
    REFERENCES `ProEvents`.`Funcionário` (`ID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ProEvents`.`Funcionário_has_Gerente`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ProEvents`.`Funcionário_has_Gerente` (
  `Funcionário_Gerente` INT NOT NULL,
  `Funcionário_ID` INT NOT NULL,
  PRIMARY KEY (`Funcionário_Gerente`, `Funcionário_ID`),
  CONSTRAINT `fk_Funcionário_has_Funcionário_Funcionário1`
    FOREIGN KEY (`Funcionário_Gerente`)
    REFERENCES `ProEvents`.`Funcionário` (`ID`),
  CONSTRAINT `fk_Funcionário_has_Funcionário_Funcionário2`
    FOREIGN KEY (`Funcionário_ID`)
    REFERENCES `ProEvents`.`Funcionário` (`ID`))
ENGINE = InnoDB;
