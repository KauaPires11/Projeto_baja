-- Inserção de Dados Iniciais de Teste (DML) - Projeto Baja

-- 1. Inserir os Subsistemas
INSERT INTO SUBSISTEMAS (nome_pasta, descricao) VALUES 
('Estruturas', 'Responsável pelo chassis tubular, simulações FEA e segurança do piloto.'),
('Powertrain', 'Responsável pelo motor, transmissão, CVT e sistema de escape.'),
('Suspensão', 'Responsável pelos braços oscilantes, amortecedores, geometria e direção.'),
('Elétrica', 'Responsável pela centralina, telemetria, chicote elétrico e segurança.');

-- 2. Inserir Membros de Teste (Vinculados aos Subsistemas)
-- Nota: Um líder e membros comuns para testar as regras de permissão e handover
INSERT INTO MEMBRO (nome, ra, email, cargo, status_ativo, certificado_liberado, data_entrada, id_subsistemas) VALUES 
('Giovanni Gasparetto', '800136', 'gmgasparetto@estudante.ufscar.br', 'Lider', TRUE, FALSE, '2024-03-01', 1),
('Kauã Ferreira Pires', '823507', 'kfpires@estudante.ufscar.br', 'Membro', TRUE, FALSE, '2024-03-01', 2),
('Kenji Asaeda', '801092', 'kenjiasaeda123@gmail.com', 'Membro', TRUE, FALSE, '2024-08-15', 3),

-- 3. Inserir Tarefas Iniciais no Cronograma (Gantt)
INSERT INTO TAREFA_GANTT (titulo, descricao, data_inicio_prevista, data_fim_prevista, status, id_subsistemas, id_responsavel) VALUES 
('Análise de tensões do chassis', 'Realizar simulação de elementos finitos (FEA) no modelo 3D principal.', '2026-03-10', '2026-03-25', 'Pendente', 1, 1),
('Calibragem da CVT', 'Testar diferentes conjuntos de molas e pesos na secundária da CVT.', '2026-03-12', '2026-03-30', 'Pendente', 2, 2),
('Fabricação das bandejas de suspensão', 'Corte a laser e solda TIG das bandejas dianteiras.', '2026-03-15', '2026-04-05', 'Pendente', 3, 3);
