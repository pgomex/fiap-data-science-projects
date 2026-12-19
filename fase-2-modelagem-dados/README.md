# Fase 2 — Modelagem de dados

Trabalho em grupo para a FIAP sobre a pesquisa de satisfação das entregas do e-commerce fictício Melhores Compras. O modelo dimensional usa uma arquitetura snowflake, com dimensões de cliente, produto, localização, centro de distribuição e tempo.

## Arquivos

- `criar.sql`: cria as dimensões e a tabela fato em SQL Oracle.
- `apagar.sql`: remove as tabelas criadas pelo projeto.
- `snowflake_relacional.pdf`: diagrama do modelo.

Os scripts definem a estrutura, sem dados. Execute-os em um ambiente de teste; `apagar.sql` remove as tabelas e seus vínculos.
