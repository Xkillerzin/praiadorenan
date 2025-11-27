CREATE DATABASE ModelPraia;
USE ModelPraia;
 
CREATE TABLE Cliente (
    idCliente INT NOT NULL AUTO_INCREMENT,
    nomeCliente VARCHAR(50) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    PRIMARY KEY (idCliente)
);
 
CREATE TABLE Funcionario (
    idFuncionario INT NOT NULL AUTO_INCREMENT,
    nomeFuncionario VARCHAR(50) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    celular CHAR(11) NOT NULL,
    PRIMARY KEY (idFuncionario)
);
 
CREATE TABLE Equipamento (
    idEquipamento INT NOT NULL AUTO_INCREMENT,
    nomeEquipamento VARCHAR(50) UNIQUE NOT NULL,
    qtd INT NOT NULL,
    valorHora DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (idEquipamento)
);
 
 
CREATE TABLE Aluguel (
    idAluguel INT NOT NULL AUTO_INCREMENT,
    idCliente INT NOT NULL,
    idEquipamento INT NOT NULL,
    idFuncionario INT NOT NULL,
    dataHoraRetirada DATETIME NOT NULL,
    dataHoraDevolucao DATETIME,
    valorAPagar DECIMAL(10,2),
    valorPago DECIMAL(10,2),
    pago BIT DEFAULT 0,
    formaPagamento VARCHAR(50),
    qtVezes INT,
    PRIMARY KEY (idAluguel),
    CONSTRAINT fk_Aluguel_Cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    CONSTRAINT fk_Aluguel_Equipamento FOREIGN KEY (idEquipamento) REFERENCES Equipamento(idEquipamento),
    CONSTRAINT fk_Aluguel_Funcionario FOREIGN KEY (idFuncionario) REFERENCES Funcionario(idFuncionario)
);
 
 
/*  1) Utilizando o comando ALTER TABLE, adicionar à tabela cliente já criada os seguintes atributos: 
email, cidade, estado, endereço (lembre-se que trata-se de atributo composto)  */
ALTER TABLE Cliente
ADD COLUMN email VARCHAR(50),
ADD COLUMN cidade VARCHAR(50),
ADD COLUMN estado CHAR(2),
ADD COLUMN tipoLogradouro VARCHAR(20),
ADD COLUMN nomeLogradouro VARCHAR(50),
ADD COLUMN numero VARCHAR(10),
ADD COLUMN complemento VARCHAR(50);
 
 
 
/* 2) Apagar da Tabela Aluguel o atributo idEquipamento, pois criaremos uma outra tabela para conter tal atributo. Use o comando para dropar colunas para fazer isso.  */
/*  REMOVENDO CHAVE ESTRANGEIRA */
ALTER TABLE Aluguel
DROP FOREIGN KEY fk_Aluguel_Equipamento;
 
/* 2.1)REMOVENDO COLUNA DO ID */ 
ALTER TABLE Aluguel
DROP COLUMN idEquipamento;
 
 
/* 3) Criar a tabela associativa AluguelEquipamento com os seguintes atributos:
idAluguemEquipamento PK
idAluguel FK
idEquipamento FK
valorUnitario 
valorItem
quantidade  */
 
CREATE TABLE AluguelEquipamento (
    idAluguelEquipamento INT NOT NULL AUTO_INCREMENT,
    idAluguel INT NOT NULL,
    idEquipamento INT NOT NULL,
    valorUnitario DECIMAL(10,2) NOT NULL,
    valorItem DECIMAL(10,2),
    qtd INT DEFAULT 1,
    PRIMARY KEY (idAluguelEquipamento),
    CONSTRAINT fk_AluguelEquipamento_Aluguel FOREIGN KEY (idAluguel) REFERENCES Aluguel(idAluguel),
    CONSTRAINT fk_AluguelEquipamento_Equipamento FOREIGN KEY (idEquipamento) REFERENCES Equipamento(idEquipamento)
);
 
 
/* 4) Inserir 20 clientes segundo o seguinte critério:
Donald, email uol, Santos SP, mora em casa 
Margarida, email uol, São Vicente SP,
Patinhas, email uol, Florianópolis SC, mora em casa 
Huguinho, email gmail, Santos SP,
Luizinho, email gmail, Praia Grande SP,
Zezinho, email gmail, São Vicente SP, mora em casa 
Pardal, email uol, Santos SP, mora em casa 
Zé Carioca, Rio de Janeiro RJ, mora em casa 
Mickey, email hotmail, Recife PE,
Minie,  email gmail, Recife PE,
Pateta,  email gmail, 
Branca de Neve, email hotmail, São Joaquim SC, 
Aladin, email gmail, Belém PA,
Cinderela, email hotmail, Goiania GO, mora em casa 
Mulan , email gmail, Rio das Ostras RJ,
Moana , email gmail, Parati RJ,
Asnésio, email uol, Belo Horizonte MG, 
Maga Patalógica, email gmail, Cubatão SP,
Capitão Boeing, email uol, Manaus AM, mora em casa
Pão Duro Mac Money, email ig, Osasco SP */
INSERT INTO Cliente (nomeCliente, email, cidade, estado, tipoLogradouro, nomeLogradouro, numero, complemento, cpf)
VALUES 
('Donald', 'donald@uol.com', 'Santos', 'SP', 'Rua', 'das Flores', '100', 'casa', '11111111111'),
('Margarida', 'margarida@uol.com', 'São Vicente', 'SP', 'Rua', 'das Laranjeiras', '200', NULL, '22222222222'),
('Patinhas', 'patinhas@uol.com', 'Florianópolis', 'SC', 'Rua', 'das Palmeiras', '50', 'casa', '33333333333'),
('Huguinho', 'huguinho@gmail.com', 'Santos', 'SP', 'Rua', 'das Hortências', '120', NULL, '44444444444'),
('Luizinho', 'luizinho@gmail.com', 'Praia Grande', 'SP', 'Avenida', 'Atlântica', '300', NULL, '55555555555'),
('Zezinho', 'zezinho@gmail.com', 'São Vicente', 'SP', 'Rua', 'das Acácias', '75', 'casa', '66666666666'),
('Pardal', 'pardal@uol.com', 'Santos', 'SP', 'Rua', 'das Azaléias', '22', 'casa', '77777777777'),
('Zé Carioca', 'zecarioca@gmail.com', 'Rio de Janeiro', 'RJ', 'Rua', 'das Orquídeas', '10', 'casa', '88888888888'),
('Mickey', 'mickey@hotmail.com', 'Recife', 'PE', 'Rua', 'dos Girassóis', '12', NULL, '99999999999'),
('Minie', 'minie@gmail.com', 'Recife', 'PE', 'Rua', 'das Violetas', '15', NULL, '12312312312'),
('Pateta', 'pateta@gmail.com', 'Fortaleza', 'CE', 'Rua', 'das Margaridas', '101', NULL, '32132132132'),
('Branca de Neve', 'brancadeneve@hotmail.com', 'São Joaquim', 'SC', 'Rua', 'das Rosas', '18', NULL, '45645645645'),
('Aladin', 'aladin@gmail.com', 'Belém', 'PA', 'Rua', 'das Palmeiras', '200', NULL, '65465465465'),
('Cinderela', 'cinderela@hotmail.com', 'Goiania', 'GO', 'Rua', 'das Camélias', '88', 'casa', '78978978978'),
('Mulan', 'mulan@gmail.com', 'Rio das Ostras', 'RJ', 'Rua', 'das Flores', '77', NULL, '98798798798'),
('Moana', 'moana@gmail.com', 'Parati', 'RJ', 'Rua', 'das Dunas', '33', NULL, '14714714714'),
('Asnésio', 'asnesio@uol.com', 'Belo Horizonte', 'MG', 'Rua', 'das Acácias', '5', NULL, '25825825825'),
('Maga Patalógica', 'maga@gmail.com', 'Cubatão', 'SP', 'Rua', 'das Palmeiras', '12', NULL, '36936936936'),
('Capitão Boeing', 'capitao@uol.com', 'Manaus', 'AM', 'Rua', 'dos Pássaros', '1', 'casa', '15915915915'),
('Pão Duro Mac Money', 'paoduro@ig.com', 'Osasco', 'SP', 'Rua', 'dos Pinheiros', '55', NULL, '75375375375');
 
 
/*  5)Inserir 03 funcionários com dados aleatórios, mas com os seguintes nomes:
Cebolinha,
Cascão, 
Chico Bento */
 
INSERT INTO Funcionario (nomeFuncionario, cpf, celular)
VALUES
('Cebolinha', '12345678901', '13987654321'),
('Cascão', '23456789012', '13976543210'),
('Chico Bento', '34567890123', '13965432109');
 
 
/*  5)Inserir os seguintes equipamentos:
Cadeira 02 posições - 50 unidades - R$2,00
Cadeira 04 posições - 100 unidades - R$3,50
Guarda Sol P - 40 unidades - R$2,00
Guarda Sol G - 60 unidades - R$3,00
Mesinha - 30 unidades - R$1,50 */
INSERT INTO Equipamento (nomeEquipamento, qtd, valorHora)
VALUES
('Cadeira 02 posições', 50, 2.00),
('Cadeira 04 posições', 100, 3.50),
('Guarda Sol P', 40, 2.00),
('Guarda Sol G', 60, 3.00),
('Mesinha', 30, 1.50);
 
 
SELECT * FROM funcionario;
 
 
SELECT 
    A.idAluguel,
    C.nomeCliente AS Cliente,
    F.nomeFuncionario AS Funcionario,
    A.dataHoraRetirada AS Data_Retirada,
    A.dataHoraDevolucao AS Data_Devolucao,
    A.valorAPagar AS Valor_Total,
    CASE 
        WHEN A.pago = 1 THEN 'Pago'
        ELSE 'Pendente'
    END AS Status_Pagamento,
    A.formaPagamento AS Forma_Pagamento
FROM Aluguel A
JOIN Cliente C ON A.idCliente = C.idCliente
JOIN Funcionario F ON A.idFuncionario = F.idFuncionario
ORDER BY A.dataHoraRetirada DESC;
 
 
SELECT 
    A.idAluguel,
    C.nomeCliente AS Cliente,
    E.nomeEquipamento AS Equipamento,
    AE.qtd AS Quantidade,
    AE.valorUnitario AS Valor_Unitário,
    AE.valorItem AS Valor_Total_Item
FROM AluguelEquipamento AE
JOIN Aluguel A ON AE.idAluguel = A.idAluguel
JOIN Equipamento E ON AE.idEquipamento = E.idEquipamento
JOIN Cliente C ON A.idCliente = C.idCliente
ORDER BY A.idAluguel, E.nomeEquipamento;
 
 
SELECT 
    C.nomeCliente AS Cliente,
    SUM(AE.valorItem) AS Total_Gasto
FROM Cliente C
JOIN Aluguel A ON C.idCliente = A.idCliente
JOIN AluguelEquipamento AE ON A.idAluguel = AE.idAluguel
GROUP BY C.nomeCliente
ORDER BY Total_Gasto DESC;
 
 

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada, pago)
VALUES (1, 1, '2024-11-15 10:00:00', 0);

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, valorItem, qtd)
VALUES (LAST_INSERT_ID(), 1, 2.00, 2.00, 1);



SELECT 
    F.nomeFuncionario,
    F.cpf,
    A.dataHoraRetirada,
    E.nomeEquipamento
FROM Funcionario F
LEFT JOIN Aluguel A ON F.idFuncionario = A.idFuncionario
LEFT JOIN AluguelEquipamento AE ON A.idAluguel = AE.idAluguel
LEFT JOIN Equipamento E ON AE.idEquipamento = E.idEquipamento
ORDER BY F.nomeFuncionario, A.dataHoraRetirada DESC;



SELECT 
    C.nomeCliente,
    C.cpf,
    A.dataHoraRetirada,
    F.nomeFuncionario AS Atendente
FROM Aluguel A
JOIN Cliente C ON A.idCliente = C.idCliente
JOIN Funcionario F ON A.idFuncionario = F.idFuncionario
WHERE A.dataHoraRetirada BETWEEN '2024-12-01' AND '2024-12-31 23:59:59'
ORDER BY A.dataHoraRetirada DESC;



SELECT 
    E.nomeEquipamento,
    COALESCE(SUM(AE.qtd), 0) AS totalAlugado
FROM Equipamento E
LEFT JOIN AluguelEquipamento AE ON E.idEquipamento = AE.idEquipamento
GROUP BY E.idEquipamento
ORDER BY totalAlugado DESC;



SELECT 
    SUM(AE.valorItem) AS Arrecadacao
FROM AluguelEquipamento AE
JOIN Aluguel A ON AE.idAluguel = A.idAluguel
WHERE A.dataHoraRetirada BETWEEN '2024-12-24' AND '2024-12-31 23:59:59';



UPDATE Equipamento
SET valorHora = valorHora * 1.10;



SELECT 
    COALESCE(formaPagamento, 'NÃO PAGO') AS FormaPagamento,
    COUNT(*) AS Quantidade
FROM Aluguel
GROUP BY formaPagamento
ORDER BY Quantidade ASC;



SELECT 
    DATE(A.dataHoraRetirada) AS Dia,
    SUM(AE.valorItem) AS Faturamento
FROM Aluguel A
JOIN AluguelEquipamento AE ON A.idAluguel = AE.idAluguel
WHERE A.dataHoraRetirada BETWEEN '2024-12-01' AND '2024-12-31 23:59:59'
GROUP BY Dia
ORDER BY Dia;





DELETE FROM AluguelEquipamento
WHERE idAluguel = 1;


	DELETE FROM Aluguel
		WHERE idAluguel = 1;
		
		
/*1. Se tentar excluir direto da tabela Aluguel teremos um problema? Sim.
O problema ocorre porque existem registros em tabelas relacionadas que dependem do aluguel, como:

AluguelEquipamento (tabela associativa)

AluguelFormaPagamento (se existir)

Outras tabelas que possuem FK (chave estrangeira) apontando para idAluguel.

Quando tentamos dar:

DELETE FROM Aluguel WHERE idAluguel = X; 

2. Por que isto ocorre?

Porque o banco de dados protege a integridade referencial.

Ou seja:

Se você excluir um aluguel que ainda tem equipamentos vinculados,

você deixaria registros “órfãos” na tabela AluguelEquipamento.

O MySQL impede isso.

3. Como resolver?


Solução – Excluir primeiro nas tabelas filhas e depois na tabela aluguel

(forma mais comum e aceita em provas)

Código correto:
DELETE FROM AluguelEquipamento
WHERE idAluguel = 1;

DELETE FROM AluguelFormaPagamento
WHERE idAluguel = 1;   -- se tiver essa tabela

DELETE FROM Pagamento
WHERE idAluguel = 1;   -- caso exista pagamento ligado ao aluguel

DELETE FROM Aluguel
WHERE idAluguel = 1;


Explicação:
Primeiro você apaga tudo que depende do aluguel,
e só por último apaga o aluguel em si.

*/

SELECT 
    E.nomeEquipamento,
    COALESCE(SUM(AE.qtd), 0) AS totalDez
FROM Equipamento E
LEFT JOIN AluguelEquipamento AE ON E.idEquipamento = AE.idEquipamento
LEFT JOIN Aluguel A ON AE.idAluguel = A.idAluguel
    AND A.dataHoraRetirada BETWEEN '2024-12-01' AND '2024-12-31 23:59:59'
GROUP BY E.idEquipamento
HAVING totalDez < 5;
