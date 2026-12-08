# Banco de dados de transporte público

Projeto acadêmico em MariaDB que relaciona linhas de ônibus, veículos, motoristas e viagens. A base permite investigar questões de operação e manutenção, como quais viagens tiveram atrasos registrados, quais veículos estão sem viagens e quanto foi gasto no conserto de cada ônibus.

O projeto contém **22 tabelas**, **272 registros fictícios** e **18 consultas SQL**. O [relatório final](docs/relatorio-final.pdf) apresenta a modelagem, o mapeamento relacional, os resultados das consultas e a relação do trabalho com o ODS 11 — Cidades e Comunidades Sustentáveis.

## Como executar

1. Abra uma conexão com o **MariaDB** no DBeaver ou no HeidiSQL. Use uma instância em que o banco `TransportePublico` esteja vazio ou ainda precise ser criado.
2. Execute o script de [criação e carga](sql/01-criacao-e-carga.sql) completo, uma única vez. Ele cria o banco, as tabelas e suas chaves e insere os dados de exemplo.
3. Execute a [listagem das tabelas](sql/02-listagem-das-tabelas.sql) para conferir os registros.
4. Abra as [consultas do projeto](sql/03-consultas.sql). Para testar uma pergunta específica, execute `USE TransportePublico;` e depois o `SELECT` numerado que deseja explorar.

No cliente de terminal do MariaDB, abra a conexão a partir da pasta deste repositório e execute os arquivos na mesma ordem:

```sql
SOURCE sql/01-criacao-e-carga.sql;
SOURCE sql/02-listagem-das-tabelas.sql;
SOURCE sql/03-consultas.sql;
```

## Consultas para explorar

| Consulta | Pergunta | Resultado com a base de exemplo |
| --- | --- | --- |
| 10 | Quais ocorrências foram registradas como atraso e em quais viagens? | 3 ocorrências |
| 11 | Quais empresas estão cadastradas e ainda não têm ônibus? | 5 empresas |
| 15 | Quais ônibus acumularam mais de R$ 600 em consertos? | 6 ônibus. O de placa ABC0004 lidera com R$ 1.400 |
| 18 | Quais viagens tiveram pelo menos duas ocorrências? | 4 viagens |

## Modelo de dados

Cada viagem referencia um motorista, um itinerário e um horário programado. A tabela `realiza` relaciona a viagem ao veículo utilizado. Já `Conserto` vincula cada serviço ao ônibus e ao mecânico responsável, permitindo somar o custo de manutenção por veículo.

![Diagrama entidade-relacionamento do sistema de transporte público](docs/modelo-entidade-relacionamento.jpg)

## Autoria

Rodrigo Cirino Bonfim, Enzo Massahiro Nogueira Kai e Eduardo Kenzo Hayashi.
