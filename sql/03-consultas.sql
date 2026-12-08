USE TransportePublico;
-- 1. Listar os onibus e suas empresas.
SELECT o.cod_onibus, o.placa, o.modelo, e.nome AS empresa
FROM Onibus o JOIN Empresa_Transporte e 
ON o.cod_empresaTransporte = e.cod_empresaTransporte 
ORDER BY o.cod_onibus;

-- 2. Listar motoristas da empresa de codigo 1.
SELECT m.cod_Funcionarios, f.nome, e.nome AS empresa 
FROM Motoristas m JOIN Funcionarios f 
ON (m.cod_Funcionarios = f.cod_Funcionarios) 
JOIN Empresa_Transporte e 
ON (f.cod_empresaTransporte = e.cod_empresaTransporte) 
WHERE e.cod_empresaTransporte = 1 
ORDER BY m.cod_Funcionarios;

-- 3. Mostrar consertos com placa e custo.
SELECT o.placa, c.data, c.custo, c.tipo 
FROM Conserto c 
JOIN Onibus o 
ON (c.cod_onibus = o.cod_onibus) 
ORDER BY c.data;

-- 4. Mostrar mecanicos responsaveis por consertos acima de R$ 500.
SELECT f.nome, c.cod_onibus, c.custo 
FROM Mecanicos m JOIN Funcionarios f 
ON (m.cod_Funcionarios = f.cod_Funcionarios) 
JOIN Conserto c 
ON (m.cod_Funcionarios = c.cod_Funcionarios) 
WHERE c.custo > 500 
ORDER BY c.custo;

-- 5. Listar linhas e suas empresas.
SELECT l.nome AS linha, e.nome AS empresa 
FROM Linha_Onibus l JOIN Empresa_Transporte e 
ON (l.cod_empresaTransporte = e.cod_empresaTransporte) 
ORDER BY l.cod_LinhaOnibus;

-- 6. Mostrar horarios programados antes das 08h e suas linhas.
SELECT l.nome, h.horarioPrevisto, h.dia 
FROM HorariosProgramados h JOIN Linha_Onibus l 
ON (h.cod_LinhaOnibus = l.cod_LinhaOnibus) 
WHERE h.horarioPrevisto < '08:00:00' 
ORDER BY h.horarioPrevisto, l.cod_LinhaOnibus;

-- 7. Listar viagens do dia 01/12/2026 e seus motoristas.
SELECT v.cod_viagem, v.horarioSaida, f.nome 
FROM Viagens v JOIN Motoristas m 
ON (v.cod_Funcionarios = m.cod_Funcionarios) 
JOIN Funcionarios f 
ON (m.cod_Funcionarios = f.cod_Funcionarios) 
WHERE v.data = '2026-12-01' 
ORDER BY v.cod_viagem;

-- 8. Listar viagens e placas dos onibus utilizados.
SELECT v.cod_viagem, o.placa, v.data 
FROM Viagens v JOIN realiza r 
ON (v.cod_viagem = r.cod_viagem) 
JOIN Onibus o 
ON (r.cod_onibus = o.cod_onibus) 
ORDER BY v.cod_viagem;

-- 9. Listar itinerarios e linhas correspondentes.
SELECT i.cod_itinerarios, i.descricao, l.nome AS linha 
FROM Itinerarios i JOIN possuir p 
ON (i.cod_itinerarios = p.cod_itinerarios) 
JOIN Linha_Onibus l 
ON (p.cod_LinhaOnibus = l.cod_LinhaOnibus) 
ORDER BY i.cod_itinerarios;

-- 10. Mostrar ocorrencias de atraso com a data da viagem.
SELECT o.cod_ocorrencias, v.cod_viagem, v.data, o.horarioAcontecimento 
FROM OcorrenciasOperacionais o 
JOIN registro_ocorrencias r 
ON (o.cod_ocorrencias = r.cod_ocorrencias) 
JOIN Viagens v 
ON (r.cod_viagem = v.cod_viagem) 
WHERE o.tipo = 'Atraso' 
ORDER BY o.cod_ocorrencias;

-- 11. Listar empresas sem onibus cadastrados.
SELECT e.cod_empresaTransporte, e.nome 
FROM Empresa_Transporte e LEFT JOIN Onibus o 
ON (e.cod_empresaTransporte = o.cod_empresaTransporte) 
WHERE o.cod_onibus IS NULL 
ORDER BY e.cod_empresaTransporte;

-- 12. Listar onibus sem viagens registradas.
SELECT o.cod_onibus, o.placa 
FROM Onibus o LEFT JOIN realiza r 
ON (o.cod_onibus = r.cod_onibus) 
WHERE r.cod_viagem IS NULL 
ORDER BY o.cod_onibus;

-- 13. Listar viagens sem ocorrencias.
SELECT v.cod_viagem, v.data 
FROM Viagens v LEFT JOIN registro_ocorrencias o 
ON (v.cod_viagem = o.cod_viagem) 
WHERE o.cod_ocorrencias IS NULL 
ORDER BY v.cod_viagem;

-- 14. Mostrar empresas com pelo menos dois onibus.
SELECT e.nome, COUNT(o.cod_onibus) AS quantidade 
FROM Empresa_Transporte e JOIN Onibus o 
ON (e.cod_empresaTransporte = o.cod_empresaTransporte) 
GROUP BY e.cod_empresaTransporte, e.nome 
HAVING COUNT(o.cod_onibus) >= 2 
ORDER BY quantidade DESC, e.nome;

-- 15. Mostrar onibus cujo custo total de consertos supera R$ 600.
SELECT o.placa, SUM(c.custo) AS total 
FROM Onibus o JOIN Conserto c 
ON (o.cod_onibus = c.cod_onibus) 
GROUP BY o.cod_onibus, o.placa 
HAVING SUM(c.custo) > 600 
ORDER BY total DESC, o.placa;

-- 16. Mostrar tipos de conserto com custo medio acima de R$ 400.
SELECT tipo, ROUND(AVG(custo), 2) AS media 
FROM Conserto 
GROUP BY tipo 
HAVING AVG(custo) > 400 
ORDER BY media DESC, tipo;

-- 17. Mostrar linhas com mais de uma viagem.
SELECT l.nome, COUNT(e.cod_viagem) AS quantidade 
FROM Linha_Onibus l JOIN executa e 
ON (l.cod_LinhaOnibus = e.cod_LinhaOnibus) 
GROUP BY l.cod_LinhaOnibus, l.nome 
HAVING COUNT(e.cod_viagem) > 1 
ORDER BY quantidade DESC, l.nome;

-- 18. Mostrar viagens com pelo menos duas ocorrencias.
SELECT v.cod_viagem, COUNT(o.cod_ocorrencias) AS quantidade 
FROM Viagens v JOIN registro_ocorrencias o 
ON (v.cod_viagem = o.cod_viagem)
GROUP BY v.cod_viagem 
HAVING COUNT(o.cod_ocorrencias) >= 2 
ORDER BY quantidade DESC, v.cod_viagem;
