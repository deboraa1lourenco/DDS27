-- Cria o banco
CREATE DATABASE campeonato;

-- Utilizando o banco
USE campeonato;

-- Cria a tabela equipe
CREATE TABLE equipe(
      cod_equipe INT PRIMARY KEY AUTO_INCREMENT,
      nome_equipe VARCHAR(47) NOT NULL,
      sigla_equipe CHAR(3) UNIQUE,
      estado CHAR(2)
);

-- Cria a tabela de jogador
CREATE TABLE jogador(
      cod_jogador INT PRIMARY KEY AUTO_INCREMENT,
      nome VARCHAR(50) NOT NULL,
      nacionalidade VARCHAR(50),
      altura DECIMAL(3,2),
      peso DECIMAL(6,3),
      idade INT,
      numero_camisa INT,
      posicao ENUM("GOLEIRO", "ZAGUEIRO", "MEIO-CAMPO", "ATACANTE"),
      id_equipe INT,
      FOREIGN KEY (id_equipe) REFERENCES equipe(cod_equipe)
);

-- CRUD NO BANCO
-- C = CREATE
-- FORMA 1 - COM COLUNAS
INSERT INTO equipe (nome_equipe, sigla_equipe, estado)
        VALUES("Gama","GAM","DF");

-- FORMA 2 - SEM COLUNAS
INSERT INTO equipe
VALUES (DEFAULT, "Vasco da Gama", "VAS", "RJ");

INSERT INTO equipe
VALUES (DEFAULT, "Gremio", "GRE", "RS");

INSERT INTO equipe
VALUES (DEFAULT, "Flamengo", "FLA", "RJ");

INSERT INTO equipe
VALUES (DEFAULT, "Inter", "INT", "RS");

-- INSERINDO VARIAS EQUIPES
INSERT INTO equipe (nome_equipe, sigla_equipe, estado)
        VALUES
        ("São Paulo","SPA","SP"),
        ("Real Madrid","RMD","PA"),
        ("Manchester United","MUN","AC");
-- R - READ
SELECT * FROM equipe;

-- U - UPDATE
UPDATE equipe
SET estado = "MD"
WHERE nome_equipe = "Real Madrid";

-- D DELETE 
DELETE FROM equipe
WHERE cod_equipe = 6;

INSERT INTO jogador (nome, peso, numero_camisa, posicao, id_equipe)
		VALUES("Alisson", 66.0, 2, "GOLEIRO", 4),
			  ("Fred", 66.0, 5, "GOLEIRO", 1),
              ("Gabriel", 62.0, 1, "GOLEIRO", 3);
              
-- Ver a tabela de jogadores 
SELECT * FROM jogador;










