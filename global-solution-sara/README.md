# SARA: triagem de relatos em situações de desastre

O SARA (Sistema de Análise de Redes Sociais para Assistência em Desastres) é uma proposta desenvolvida em grupo para a Global Solution da FIAP. A ideia é transformar publicações dispersas em uma fila de relatos para análise de equipes de resposta, sem tratar uma mensagem de rede social como ocorrência confirmada.

## Como funcionaria

1. **Coleta:** filtrar publicações do X/Twitter por termos ligados à situação de emergência, conforme os limites da fonte.
2. **Tratamento:** limpar e normalizar texto antes da classificação.
3. **Análise:** classificar necessidades como resgate, água, alimento e abrigo; identificar temas e possíveis referências a locais.
4. **Visualização:** organizar os relatos em um painel, com visão agregada das regiões e uma fila para triagem.

A proposta compara alternativas de classificação e análise textual, de modelos como SVM e Random Forest a BERTimbau. Também considera reconhecimento de entidades para identificar referências geográficas e um painel prototipado conceitualmente com Streamlit ou Dash.

## Limites da proposta

O SARA não foi apresentado aqui como sistema em produção. Não há métricas de acurácia, prova de resposta mais rápida ou validação junto a equipes de emergência nesta publicação. Relatos podem ser duplicados, imprecisos ou falsos. Uma implementação exigiria validação humana antes de escalar alertas, minimização de dados pessoais e cuidado com a exposição de localizações exatas.

A versão pública inclui apenas este estudo de caso. Não acompanha bases originais, publicações coletadas nem documentos da equipe.
