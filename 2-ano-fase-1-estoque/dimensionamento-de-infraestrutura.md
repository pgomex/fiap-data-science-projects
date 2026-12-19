# Dimensionamento de infraestrutura

Premissas da estimativa acadêmica de estoque para o e-commerce fictício Melhores Compras. Os números descrevem um cenário de capacidade, não consumo medido nem cotação atual.

- **Computação:** 2 instâncias Windows e 4 Linux, com 4 vCPUs e 32 GB de RAM por instância. Total: **24 vCPUs e 192 GB de RAM**, com 730 horas mensais de operação por instância.
- **Armazenamento:** 5 TB estruturados e 2 TB não estruturados no início. Crescimento anual composto de 30% para ambos e divisão fixa de 80% para acesso frequente e 20% para acesso menos frequente.
- **Tráfego externo:** a planilha assume 0 TB/mês de saída para a internet. É uma hipótese do exercício, não uma previsão de custo de transferência.

| Ano | Estruturados (TB) | Não estruturados (TB) | Total (TB) | Frequente (TB) | Menos frequente (TB) |
| --- | ---: | ---: | ---: | ---: | ---: |
| 0 | 5 | 2 | 7 | 5,6 | 1,4 |
| 1 | 6,5 | 2,6 | 9,1 | 7,28 | 1,82 |
| 2 | 8,45 | 3,38 | 11,83 | 9,464 | 2,366 |
| 3 | 10,985 | 4,394 | 15,379 | 12,3032 | 3,0758 |

O volume do ano *n* é o volume inicial multiplicado por 1,3 elevado a *n*. A tabela mantém tudo em TB para não misturar a convenção decimal com o fator binário usado na planilha. O [PDF de orçamento](orcamentos.pdf) é a estimativa original do trabalho; preços e tipos de instância precisariam de nova validação para uso real.
