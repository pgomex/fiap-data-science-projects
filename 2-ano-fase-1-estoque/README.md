# 2º ano, Fase 1 — Modelo dimensional de estoque

Trabalho em grupo do curso de Ciência de Dados da FIAP para o e-commerce fictício Melhores Compras. A entrega modela o estoque com uma tabela fato e dimensões de tempo, produto, fornecedor, categoria e centro de distribuição.

## Arquivos

- [modelo-dimensional-fisico.pdf](modelo-dimensional-fisico.pdf): diagramas do modelo dimensional e físico.
- [dicionario-de-dados.pdf](dicionario-de-dados.pdf): descrição dos campos, tipos e regras do modelo.
- [cria.sql](cria.sql): DDL de criação das tabelas e restrições, gerado pelo Oracle SQL Developer Data Modeler.
- [apaga.sql](apaga.sql): DDL de remoção das tabelas com suas restrições.

## Observações

Os scripts foram gerados para Oracle Database 11g e não foram executados nesta revisão. O arquivo de remoção usa DROP TABLE e pode excluir tabelas e dados; avalie o ambiente antes de executá-lo. Os arquivos descrevem a estrutura, sem registros de estoque.

## Planejamento do estoque

- [Matriz dimensional de estoque](matriz-de-estoque.md): métricas por categoria, produto, tempo, centro de distribuição e fornecedor.
- [Dimensionamento de infraestrutura](dimensionamento-de-infraestrutura.md): hipóteses de capacidade e projeção de armazenamento.
- [Orçamentos da entrega](orcamentos.pdf): estimativas acadêmicas, não preços atuais.
