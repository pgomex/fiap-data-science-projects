# MARK: da proposta de varejo ao pipeline de dados

Projeto em grupo da FIAP, desenvolvido no contexto do Challenge IBM. O cenário era o de um e-commerce de moda que precisava entender melhor devoluções, dificuldades de escolha de tamanho e a rotação do estoque. A ideia inicial era orientar a compra com um assistente virtual. O que tornou a entrega concreta foi preparar os dados de vendas para que a equipe pudesse analisá-los.

## Da primeira à última sprint

| Sprint | O que a equipe apresentou |
| --- | --- |
| 1 · Ideação | A proposta do assistente MARK: fazer perguntas sobre a ocasião de compra e sugerir produtos, levando em conta também a baixa rotação de alguns itens. |
| 2 · Arquitetura e preparação | O desenho para transformar o CSV de vendas de jeans em dados relacionais no Oracle 19c, com ETL em Python. O Power BI foi escolhido para a visualização. |
| 3 · Construção | Evidências do ETL, análise exploratória e um arquivo de dashboard do Power BI. |
| 4 · Entrega final | Consolidação do código de ETL: um ponto de entrada, um módulo de tratamento de dados e rotinas separadas de acesso ao banco por entidade, como produto, categoria e pedido. |

## O que dá para mostrar

O projeto conecta uma pergunta de negócio a uma entrega de dados: modelagem relacional, leitura e padronização de CSV em Python, carga em Oracle e apresentação em Power BI. Esta página descreve a entrega do grupo, sem atribuir autoria individual de módulos.

O assistente virtual e os ganhos de conversão ou redução de devoluções faziam parte da proposta. Não encontrei evidência de implantação em produção nem medições que sustentem esses ganhos. A base, os arquivos de conexão, os slides e os ZIPs originais não foram publicados.
