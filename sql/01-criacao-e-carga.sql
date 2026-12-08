CREATE DATABASE IF NOT EXISTS TransportePublico;
USE TransportePublico;

CREATE TABLE Empresa_Transporte (
    cod_empresaTransporte INT PRIMARY KEY,
    cnpj VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(15),
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE Onibus (
    cod_onibus INT PRIMARY KEY,
    placa VARCHAR(7) NOT NULL UNIQUE,
    modelo VARCHAR(50) NOT NULL,
    anoDeFabricacao INT,
    capacidadeMaxima INT,
    cod_empresaTransporte INT NOT NULL,
    FOREIGN KEY (cod_empresaTransporte) REFERENCES Empresa_Transporte(cod_empresaTransporte)
);

CREATE TABLE Funcionarios (
    cod_Funcionarios INT PRIMARY KEY,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    dataContratacao DATE,
    nome VARCHAR(100) NOT NULL,
    cod_empresaTransporte INT NOT NULL,
    FOREIGN KEY (cod_empresaTransporte)
        REFERENCES Empresa_Transporte(cod_empresaTransporte)
);

CREATE TABLE Motoristas (
    cod_Funcionarios INT PRIMARY KEY,
    numero_cnh VARCHAR(11) NOT NULL UNIQUE,
    categoriaCNH VARCHAR(3),
    FOREIGN KEY (cod_Funcionarios)
        REFERENCES Funcionarios(cod_Funcionarios)
);

CREATE TABLE Mecanicos (
    cod_Funcionarios INT PRIMARY KEY,
    especialidade VARCHAR(100),
    FOREIGN KEY (cod_Funcionarios)
        REFERENCES Funcionarios(cod_Funcionarios)
);

CREATE TABLE Conserto (
    cod_onibus INT NOT NULL,
    cod_Funcionarios INT NOT NULL,
    custo DECIMAL(10,2),
    descricao VARCHAR(255),
    data DATE NOT NULL,
    tipo VARCHAR(50),
    PRIMARY KEY (cod_onibus, cod_Funcionarios, data),
    FOREIGN KEY (cod_onibus) REFERENCES Onibus(cod_onibus),
    FOREIGN KEY (cod_Funcionarios) REFERENCES Mecanicos(cod_Funcionarios)
);

CREATE TABLE EscalaTrabalho (
    cod_escalaTrabalho INT PRIMARY KEY,
    data DATE,
    horarioInicio TIME,
    horarioFim TIME
);

CREATE TABLE possui_escala (
    cod_Funcionarios INT NOT NULL,
    cod_escalaTrabalho INT NOT NULL,
    PRIMARY KEY (cod_Funcionarios, cod_escalaTrabalho),
    FOREIGN KEY (cod_Funcionarios)
        REFERENCES Motoristas(cod_Funcionarios),
    FOREIGN KEY (cod_escalaTrabalho)
        REFERENCES EscalaTrabalho(cod_escalaTrabalho)
);

CREATE TABLE Linha_Onibus (
    cod_LinhaOnibus INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    localOrigem VARCHAR(150),
    localDestino VARCHAR(150),
    cod_empresaTransporte INT NOT NULL,
    FOREIGN KEY (cod_empresaTransporte) REFERENCES Empresa_Transporte(cod_empresaTransporte)
);

CREATE TABLE Itinerarios (
    cod_itinerarios INT PRIMARY KEY,
    descricao VARCHAR(255),
    sentidoPercurso VARCHAR(50)
);

CREATE TABLE HorariosProgramados (
    cod_HorarioProgramado INT PRIMARY KEY,
    horarioPrevisto TIME,
    dia VARCHAR(20),
    cod_LinhaOnibus INT NOT NULL,
    FOREIGN KEY (cod_LinhaOnibus) REFERENCES Linha_Onibus(cod_LinhaOnibus)
);

CREATE TABLE Viagens (
    cod_viagem INT PRIMARY KEY,
    data DATE,
    horarioSaida TIME,
    horarioChegada TIME,
    cod_itinerarios INT NOT NULL,
    cod_Funcionarios INT NOT NULL,
    cod_HorarioProgramado INT NOT NULL,
    FOREIGN KEY (cod_itinerarios) REFERENCES Itinerarios(cod_itinerarios),
    FOREIGN KEY (cod_Funcionarios) REFERENCES Motoristas(cod_Funcionarios),
    FOREIGN KEY (cod_HorarioProgramado) REFERENCES HorariosProgramados(cod_HorarioProgramado)
);

CREATE TABLE executa (
    cod_LinhaOnibus INT NOT NULL,
    cod_viagem INT NOT NULL,
    PRIMARY KEY (cod_LinhaOnibus, cod_viagem),
    FOREIGN KEY (cod_LinhaOnibus) REFERENCES Linha_Onibus(cod_LinhaOnibus),
    FOREIGN KEY (cod_viagem) REFERENCES Viagens(cod_viagem)
);

CREATE TABLE realiza (
    cod_onibus INT NOT NULL,
    cod_viagem INT NOT NULL,
    PRIMARY KEY (cod_onibus, cod_viagem),
    FOREIGN KEY (cod_onibus) REFERENCES Onibus(cod_onibus),
    FOREIGN KEY (cod_viagem) REFERENCES Viagens(cod_viagem)
);

CREATE TABLE PontoDeParada (
    cod_parada INT PRIMARY KEY,
    endereco VARCHAR(200),
    nome VARCHAR(100)
);

CREATE TABLE PontoDeOnibus (
    cod_parada INT PRIMARY KEY,
    info_acessibilidade VARCHAR(255),
    FOREIGN KEY (cod_parada)
        REFERENCES PontoDeParada(cod_parada)
);

CREATE TABLE Terminal (
    cod_parada INT PRIMARY KEY,
    capacidadeDeAtendimento INT,
    FOREIGN KEY (cod_parada)
        REFERENCES PontoDeParada(cod_parada)
);

CREATE TABLE passa (
    cod_viagem INT NOT NULL,
    cod_parada INT NOT NULL,
    PRIMARY KEY (cod_viagem, cod_parada),
    FOREIGN KEY (cod_viagem)
        REFERENCES Viagens(cod_viagem),
    FOREIGN KEY (cod_parada)
        REFERENCES PontoDeParada(cod_parada)
);

CREATE TABLE fazer (
    cod_itinerarios INT NOT NULL,
    cod_parada INT NOT NULL,
    ordem INT NOT NULL,
    PRIMARY KEY (cod_itinerarios, cod_parada),
    FOREIGN KEY (cod_itinerarios)
        REFERENCES Itinerarios(cod_itinerarios),
    FOREIGN KEY (cod_parada)
        REFERENCES PontoDeParada(cod_parada)
);

CREATE TABLE possuir (
    cod_itinerarios INT NOT NULL,
    cod_LinhaOnibus INT NOT NULL,
    PRIMARY KEY (cod_itinerarios, cod_LinhaOnibus),
    FOREIGN KEY (cod_itinerarios) REFERENCES Itinerarios(cod_itinerarios),
    FOREIGN KEY (cod_LinhaOnibus) REFERENCES Linha_Onibus(cod_LinhaOnibus)
);

CREATE TABLE OcorrenciasOperacionais (
    cod_ocorrencias INT PRIMARY KEY,
    tipo VARCHAR(50),
    descricao VARCHAR(255),
    horarioAcontecimento TIME
);

CREATE TABLE registro_ocorrencias (
    cod_viagem INT NOT NULL,
    cod_ocorrencias INT NOT NULL,
    PRIMARY KEY (cod_viagem, cod_ocorrencias),
    FOREIGN KEY (cod_viagem) REFERENCES Viagens(cod_viagem),
    FOREIGN KEY (cod_ocorrencias) REFERENCES OcorrenciasOperacionais(cod_ocorrencias)
);

INSERT INTO Empresa_Transporte VALUES
    (1, '00000000000001', '12990000001', 'Via Vale'),
    (2, '00000000000002', '12990000002', 'Mobilidade Sul'),
    (3, '00000000000003', '12990000003', 'Expresso Norte'),
    (4, '00000000000004', '12990000004', 'Rota Leste'),
    (5, '00000000000005', '12990000005', 'Trans Oeste'),
    (6, '00000000000006', '12990000006', 'Circular Centro'),
    (7, '00000000000007', '12990000007', 'Vale Urbano'),
    (8, '00000000000008', '12990000008', 'Conecta Cidade'),
    (9, '00000000000009', '12990000009', 'Via Parque'),
    (10, '00000000000010', '12990000010', 'Trans Horizonte');

INSERT INTO Onibus VALUES
    (1, 'ABC0001', 'Volkswagen', 2017, 45, 1),
    (2, 'ABC0002', 'Volvo', 2018, 50, 2),
    (3, 'ABC0003', 'Mercedes-Benz', 2019, 55, 3),
    (4, 'ABC0004', 'Volkswagen', 2020, 60, 4),
    (5, 'ABC0005', 'Volvo', 2021, 65, 5),
    (6, 'ABC0006', 'Mercedes-Benz', 2022, 70, 1),
    (7, 'ABC0007', 'Volkswagen', 2023, 75, 2),
    (8, 'ABC0008', 'Volvo', 2024, 80, 3),
    (9, 'ABC0009', 'Mercedes-Benz', 2016, 85, 4),
    (10, 'ABC0010', 'Volkswagen', 2017, 90, 5);

INSERT INTO Funcionarios VALUES
    (1, '00000000101', '2021-03-10', 'Ana Silva', 1),
    (2, '00000000102', '2022-03-10', 'Bruno Silva', 2),
    (3, '00000000103', '2023-03-10', 'Carla Silva', 3),
    (4, '00000000104', '2024-03-10', 'Diego Silva', 4),
    (5, '00000000105', '2020-03-10', 'Elisa Silva', 5),
    (6, '00000000106', '2021-03-10', 'Fabio Silva', 1),
    (7, '00000000107', '2022-03-10', 'Gabriela Silva', 2),
    (8, '00000000108', '2023-03-10', 'Hugo Silva', 3),
    (9, '00000000109', '2024-03-10', 'Julia Silva', 4),
    (10, '00000000110', '2020-03-10', 'Lucas Silva', 5),
    (101, '00000000201', '2022-05-15', 'Marcos Santos', 1),
    (102, '00000000202', '2022-05-15', 'Paulo Santos', 2),
    (103, '00000000203', '2022-05-15', 'Rita Santos', 3),
    (104, '00000000204', '2022-05-15', 'Sergio Santos', 4),
    (105, '00000000205', '2022-05-15', 'Tania Santos', 5),
    (106, '00000000206', '2022-05-15', 'Vitor Santos', 1),
    (107, '00000000207', '2022-05-15', 'Alice Santos', 2),
    (108, '00000000208', '2022-05-15', 'Caio Santos', 3),
    (109, '00000000209', '2022-05-15', 'Lia Santos', 4),
    (110, '00000000210', '2022-05-15', 'Renato Santos', 5);

INSERT INTO Motoristas VALUES
    (1, '00000000501', 'D'),
    (2, '00000000502', 'D'),
    (3, '00000000503', 'D'),
    (4, '00000000504', 'D'),
    (5, '00000000505', 'D'),
    (6, '00000000506', 'D'),
    (7, '00000000507', 'D'),
    (8, '00000000508', 'D'),
    (9, '00000000509', 'D'),
    (10, '00000000510', 'D');

INSERT INTO Mecanicos VALUES
    (101, 'Freios'),
    (102, 'Eletrica'),
    (103, 'Motor'),
    (104, 'Freios'),
    (105, 'Eletrica'),
    (106, 'Motor'),
    (107, 'Freios'),
    (108, 'Eletrica'),
    (109, 'Motor'),
    (110, 'Freios');

INSERT INTO Conserto VALUES
    (1, 101, 175, 'Revisao de freios', '2026-11-01', 'Corretivo'),
    (2, 102, 250, 'Reparo eletrico', '2026-11-02', 'Preventivo'),
    (3, 103, 325, 'Troca de filtro', '2026-11-03', 'Corretivo'),
    (4, 104, 400, 'Revisao de freios', '2026-11-04', 'Preventivo'),
    (5, 105, 475, 'Reparo eletrico', '2026-11-05', 'Corretivo'),
    (6, 106, 550, 'Troca de filtro', '2026-11-06', 'Preventivo'),
    (7, 107, 625, 'Revisao de freios', '2026-11-07', 'Corretivo'),
    (8, 108, 700, 'Reparo eletrico', '2026-11-08', 'Preventivo'),
    (1, 101, 775, 'Troca de filtro', '2026-11-09', 'Corretivo'),
    (2, 102, 850, 'Revisao de freios', '2026-11-10', 'Preventivo'),
    (3, 103, 925, 'Reparo eletrico', '2026-11-11', 'Corretivo'),
    (4, 104, 1000, 'Troca de filtro', '2026-11-12', 'Preventivo');

INSERT INTO EscalaTrabalho VALUES
    (1, '2026-12-01', '06:00:00', '14:00:00'),
    (2, '2026-12-01', '06:00:00', '14:00:00'),
    (3, '2026-12-01', '06:00:00', '14:00:00'),
    (4, '2026-12-01', '06:00:00', '14:00:00'),
    (5, '2026-12-01', '06:00:00', '14:00:00'),
    (6, '2026-12-01', '06:00:00', '14:00:00'),
    (7, '2026-12-01', '06:00:00', '14:00:00'),
    (8, '2026-12-01', '06:00:00', '14:00:00'),
    (9, '2026-12-01', '06:00:00', '14:00:00'),
    (10, '2026-12-01', '06:00:00', '14:00:00');

INSERT INTO possui_escala VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    (6, 6),
    (7, 7),
    (8, 8),
    (9, 9),
    (10, 10);

INSERT INTO Linha_Onibus VALUES
    (1, 'Linha 1 - Centro', 'Terminal Central', 'Centro', 1),
    (2, 'Linha 2 - Santana', 'Terminal Central', 'Santana', 2),
    (3, 'Linha 3 - Urbanova', 'Terminal Central', 'Urbanova', 3),
    (4, 'Linha 4 - Aquarius', 'Terminal Central', 'Aquarius', 4),
    (5, 'Linha 5 - Jardim Satelite', 'Terminal Central', 'Jardim Satelite', 5),
    (6, 'Linha 6 - Vila Industrial', 'Terminal Central', 'Vila Industrial', 1),
    (7, 'Linha 7 - Bosque', 'Terminal Central', 'Bosque', 2),
    (8, 'Linha 8 - Eugenio de Melo', 'Terminal Central', 'Eugenio de Melo', 3),
    (9, 'Linha 9 - Putim', 'Terminal Central', 'Putim', 4),
    (10, 'Linha 10 - Novo Horizonte', 'Terminal Central', 'Novo Horizonte', 5);

INSERT INTO Itinerarios VALUES
    (1, 'Terminal Central - Centro', 'Ida'),
    (2, 'Terminal Central - Santana', 'Ida'),
    (3, 'Terminal Central - Urbanova', 'Ida'),
    (4, 'Terminal Central - Aquarius', 'Ida'),
    (5, 'Terminal Central - Jardim Satelite', 'Ida'),
    (6, 'Terminal Central - Vila Industrial', 'Ida'),
    (7, 'Terminal Central - Bosque', 'Ida'),
    (8, 'Terminal Central - Eugenio de Melo', 'Ida'),
    (9, 'Terminal Central - Putim', 'Ida'),
    (10, 'Terminal Central - Novo Horizonte', 'Ida');

INSERT INTO HorariosProgramados VALUES
    (1, '06:00:00', 'Terca-feira', 1),
    (2, '07:00:00', 'Terca-feira', 2),
    (3, '08:00:00', 'Terca-feira', 3),
    (4, '09:00:00', 'Terca-feira', 4),
    (5, '10:00:00', 'Terca-feira', 5),
    (6, '06:00:00', 'Terca-feira', 6),
    (7, '07:00:00', 'Terca-feira', 7),
    (8, '08:00:00', 'Terca-feira', 8),
    (9, '09:00:00', 'Terca-feira', 9),
    (10, '10:00:00', 'Terca-feira', 10);

INSERT INTO Viagens VALUES
    (1, '2026-12-01', '06:00:00', '06:50:00', 1, 1, 1),
    (2, '2026-12-01', '07:00:00', '07:55:00', 2, 2, 2),
    (3, '2026-12-01', '08:00:00', '08:45:00', 3, 3, 3),
    (4, '2026-12-01', '09:00:00', '09:50:00', 4, 4, 4),
    (5, '2026-12-01', '10:00:00', '10:55:00', 5, 5, 5),
    (6, '2026-12-01', '06:00:00', '06:45:00', 6, 6, 6),
    (7, '2026-12-01', '07:00:00', '07:50:00', 7, 7, 7),
    (8, '2026-12-01', '08:00:00', '08:55:00', 8, 8, 8),
    (9, '2026-11-24', '06:00:00', '06:45:00', 1, 1, 1),
    (10, '2026-11-24', '07:00:00', '07:50:00', 2, 2, 2),
    (11, '2026-11-24', '08:00:00', '08:55:00', 3, 3, 3),
    (12, '2026-11-24', '09:00:00', '09:45:00', 4, 4, 4);

INSERT INTO executa VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    (6, 6),
    (7, 7),
    (8, 8),
    (1, 9),
    (2, 10),
    (3, 11),
    (4, 12);

INSERT INTO realiza VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    (6, 6),
    (7, 7),
    (8, 8),
    (1, 9),
    (2, 10),
    (3, 11),
    (4, 12);

INSERT INTO PontoDeParada VALUES
    (1, 'Rua Centro, 100', 'Ponto Centro'),
    (2, 'Rua Santana, 100', 'Ponto Santana'),
    (3, 'Rua Urbanova, 100', 'Ponto Urbanova'),
    (4, 'Rua Aquarius, 100', 'Ponto Aquarius'),
    (5, 'Rua Jardim Satelite, 100', 'Ponto Jardim Satelite'),
    (6, 'Rua Vila Industrial, 100', 'Ponto Vila Industrial'),
    (7, 'Rua Bosque, 100', 'Ponto Bosque'),
    (8, 'Rua Eugenio de Melo, 100', 'Ponto Eugenio de Melo'),
    (9, 'Rua Putim, 100', 'Ponto Putim'),
    (10, 'Rua Novo Horizonte, 100', 'Ponto Novo Horizonte'),
    (101, 'Av. Centro, 200', 'Terminal Central'),
    (102, 'Av. Santana, 200', 'Terminal Santana'),
    (103, 'Av. Urbanova, 200', 'Terminal Urbanova'),
    (104, 'Av. Aquarius, 200', 'Terminal Aquarius'),
    (105, 'Av. Jardim Satelite, 200', 'Terminal Jardim Satelite'),
    (106, 'Av. Vila Industrial, 200', 'Terminal Vila Industrial'),
    (107, 'Av. Bosque, 200', 'Terminal Bosque'),
    (108, 'Av. Eugenio de Melo, 200', 'Terminal Eugenio de Melo'),
    (109, 'Av. Putim, 200', 'Terminal Putim'),
    (110, 'Av. Novo Horizonte, 200', 'Terminal Novo Horizonte');

INSERT INTO PontoDeOnibus VALUES
    (1, 'Sem rampa'),
    (2, 'Rampa'),
    (3, 'Sem rampa'),
    (4, 'Rampa'),
    (5, 'Sem rampa'),
    (6, 'Rampa'),
    (7, 'Sem rampa'),
    (8, 'Rampa'),
    (9, 'Sem rampa'),
    (10, 'Rampa');

INSERT INTO Terminal VALUES
    (101, 120),
    (102, 140),
    (103, 160),
    (104, 180),
    (105, 200),
    (106, 220),
    (107, 240),
    (108, 260),
    (109, 280),
    (110, 300);

INSERT INTO passa VALUES
    (1, 101),
    (1, 1),
    (2, 101),
    (2, 2),
    (3, 101),
    (3, 3),
    (4, 101),
    (4, 4),
    (5, 101),
    (5, 5),
    (6, 101),
    (6, 6),
    (7, 101),
    (7, 7),
    (8, 101),
    (8, 8),
    (9, 101),
    (9, 1),
    (10, 101),
    (10, 2),
    (11, 101),
    (11, 3),
    (12, 101),
    (12, 4);

INSERT INTO fazer VALUES
    (1, 101, 1),
    (1, 1, 2),
    (2, 101, 1),
    (2, 2, 2),
    (3, 101, 1),
    (3, 3, 2),
    (4, 101, 1),
    (4, 4, 2),
    (5, 101, 1),
    (5, 5, 2),
    (6, 101, 1),
    (6, 6, 2),
    (7, 101, 1),
    (7, 7, 2),
    (8, 101, 1),
    (8, 8, 2),
    (9, 101, 1),
    (9, 9, 2),
    (10, 101, 1),
    (10, 10, 2);

INSERT INTO possuir VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    (6, 6),
    (7, 7),
    (8, 8),
    (9, 9),
    (10, 10);

INSERT INTO OcorrenciasOperacionais VALUES
    (1, 'Transito', 'Congestionamento', '06:11:00'),
    (2, 'Falha mecanica', 'Verificacao do veiculo', '07:12:00'),
    (3, 'Atraso', 'Retencao no percurso', '08:13:00'),
    (4, 'Transito', 'Congestionamento', '09:14:00'),
    (5, 'Falha mecanica', 'Verificacao do veiculo', '10:15:00'),
    (6, 'Atraso', 'Retencao no percurso', '06:16:00'),
    (7, 'Transito', 'Congestionamento', '06:17:00'),
    (8, 'Falha mecanica', 'Verificacao do veiculo', '07:18:00'),
    (9, 'Atraso', 'Retencao no percurso', '08:19:00'),
    (10, 'Transito', 'Congestionamento', '09:20:00');

INSERT INTO registro_ocorrencias VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    (6, 6),
    (1, 7),
    (2, 8),
    (3, 9),
    (4, 10);
