# Arquitetura de Big Data para o Melhores Compras

Trabalho em grupo da FIAP, 1º ano, Fase 6. O exercício propõe uma arquitetura para reunir dados de operação e comportamento de um e-commerce fictício.

O desenho considera eventos de navegação, interações em redes sociais e dados produzidos nos centros de distribuição. A proposta combina ingestão em lote e em fluxo contínuo, conforme a necessidade de cada fonte, e centraliza dados para tratamento e análise.

- **Ingestão:** NiFi e Kafka aparecem no desenho para captar e encaminhar dados.
- **Armazenamento:** a proposta discute um Data Lake com Hadoop/HDFS e o uso de bancos como MongoDB para determinados dados.
- **Processamento:** Spark é considerado para transformar e organizar os dados antes do consumo analítico.

Este é um desenho acadêmico, não uma solução implantada ou medida em produção. A entrega original e os dados não fazem parte deste repositório.

[Veja o diagrama e as decisões de arquitetura.](arquitetura.md)
