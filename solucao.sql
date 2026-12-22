WITH resumo_gestores AS (
    SELECT G.nome_gestor,
           SUM(L.valor_bruto - COALESCE(L.desconto, 0)) AS receita_liquida,
           CASE
               WHEN SUM(L.valor_bruto - COALESCE(L.desconto, 0)) >= 4000 THEN 'Meta batida'
               ELSE 'Meta nao batida'
           END AS status_meta
    FROM GESTORES_FROTA G
    INNER JOIN LOCACOES_FROTA L
        ON G.id_gestor = L.id_gestor
    WHERE L.status_locacao = 'Ativa'
    GROUP BY G.nome_gestor
)
SELECT nome_gestor,
       receita_liquida,
       status_meta,
       RANK() OVER (ORDER BY receita_liquida DESC) AS ranking_geral
FROM resumo_gestores;
