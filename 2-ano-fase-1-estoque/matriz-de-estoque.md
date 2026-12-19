# Matriz dimensional de estoque

Versão em Markdown da matriz desenvolvida em grupo na FIAP para o e-commerce fictício Melhores Compras. Um **X** indica que ao menos um atributo daquela dimensão foi ligado à métrica na matriz original. Não indica que a métrica foi calculada ou validada com dados reais.

| Métrica | Categoria | Produto | Tempo | Centro de distribuição | Fornecedor |
| --- | --- | --- | --- | --- | --- |
| Quantidade de reposição | X | X | X | X | X |
| Quantidade em estoque | | X | X | X | |
| Quantidade mínima | | X | X | X | |
| Valor do estoque | | | X | X | |
| Quantidade vendida | | X | X | | |
| Valor da venda | | X | X | X | |

A matriz destaca três perguntas do projeto: acompanhar reposição por fornecedor e centro de distribuição; comparar saldos e limites mínimos ao longo do tempo; e analisar vendas por produto em períodos de promoção ou sazonalidade. Os cruzamentos acima reproduzem o levantamento acadêmico, não uma especificação de métricas para produção.

Veja o [modelo dimensional e físico](modelo-dimensional-fisico.pdf) e o [dicionário de dados](dicionario-de-dados.pdf).
