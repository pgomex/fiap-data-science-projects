# Como os dados percorrem a arquitetura

Proposta acadêmica do Melhores Compras, da Fase 6 do primeiro ano da FIAP. O desenho abaixo resume o fluxo descrito pelo grupo. As setas representam a arquitetura proposta, não conectores configurados.

```mermaid
flowchart TD
    ERP["ERP Oracle: pedidos, clientes e estoque"] --> NIFI["Apache NiFi: coleta e roteamento"]
    WEB["E-commerce: eventos em Kafka / JSON"] --> NIFI
    LOG["Logs de navegação e erros"] --> NIFI
    SOC["Redes sociais: MongoDB"] --> NIFI
    IOT["Sensores de estoque: Cassandra"] --> NIFI
    NIFI --> LAKE["Hadoop HDFS: camada bruta do Data Lake"]
    LAKE --> SPARK["PySpark: limpeza, enriquecimento e agregação"]
    SPARK --> BI["Power BI: vendas, estoque e marketing"]
```

## Por que separar essas etapas?

| Etapa | Papel no desenho |
| --- | --- |
| NiFi | Receber e rotear dados de origens diferentes sem ligar cada origem diretamente ao consumidor. |
| HDFS | Manter os dados brutos em uma camada separada do processamento. |
| PySpark | Limpar, enriquecer e agregar os dados em lote ou em microlotes. |
| Power BI | Apresentar indicadores de vendas, estoque e marketing, sem consultar as fontes operacionais diretamente nesse desenho. |

O volume e a frequência variam por fonte: eventos da loja e sensores são exemplos de fluxos contínuos; dados estruturados do ERP e agregações de BI também podem ser tratados por lote. A entrega não validou desempenho, latência, custos, conectores nem uma implantação em produção.
