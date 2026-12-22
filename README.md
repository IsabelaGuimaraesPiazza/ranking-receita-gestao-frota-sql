Análise de Receita Líquida e Metas — Gestão de Frota (SQL)

Projeto prático de SQL focado no consolidado financeiro de contratos de locação de veículos, aplicando tratamento de nulos, regras de negócio condicionais e ranqueamento de gestores.

Objetivo

Cruzar o cadastro de gestores (GESTORES_FROTA) com o histórico de locações (LOCACOES_FROTA) para calcular a receita líquida apenas dos contratos ativos, classificar quem atingiu a meta de R$ 4.000,00 e gerar o ranking de desempenho.

USEI: SQL, INNER JOIN, SUM, COALESCE, WHERE, GROUP BY, CASE WHEN, ORDER BY, CTES
