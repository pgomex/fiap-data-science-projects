# Agrupamento de dados logísticos

Trabalho em grupo da FIAP, 2º ano, Fase 6. Este resumo cobre a parte de logística: explorar agrupamentos de pontos de entrega e discutir como eles podem apoiar o estudo de centros de distribuição.

- A primeira etapa explora agrupamentos com K-means e DBSCAN e visualiza sua distribuição.
- A segunda explora K-means com padronização de variáveis, curva do cotovelo e coeficiente de silhueta para comparar alternativas de agrupamento.
- As visualizações ajudam a interpretar os grupos. Elas não validam rotas, custos nem localização ideal de instalações.

Os dados e as coordenadas originais não foram incluídos. O exercício separado de reconhecimento facial não faz parte desta versão pública.

## Exemplo executável com dados fictícios

O [script demonstrativo](exemplo-agrupamento.py) é uma adaptação didática para o portfólio, não o notebook original. Ele padroniza 12 pontos inventados em um plano cartesiano, compara K-means de 2 a 5 grupos e imprime inércia e silhueta. Não usa rede nem exige bibliotecas externas.

```sh
python exemplo-agrupamento.py
```

A configuração com maior silhueta vale apenas para os pontos do exemplo. O método não contempla distâncias de rota, capacidade, custos ou restrições de entrega, e não serve para indicar uma localização real de centro de distribuição.
