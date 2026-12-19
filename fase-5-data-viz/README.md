# Análise de vendas e publicidade — Melhores Compras

Trabalho em grupo para o tecnólogo em Ciência de Dados da FIAP. Em um cenário fictício de e-commerce, o projeto reúne análise de vendas da linha PetShop e um estudo de gastos em publicidade.

## Vendas da linha PetShop

O trabalho em Power BI examina vendas de 2020 a 2024 por região, produto, período, forma de pagamento e centro de distribuição. Nesta pasta estão a planilha de vendas e os documentos do projeto; não há arquivo interativo do Power BI.

## Publicidade

No notebook, o grupo explora correlações e ajusta uma regressão linear usando gastos e tipo de mídia para estimar a previsão inicial de aumento de vendas presente na base. Na divisão de teste exibida, o R² é 0,9678. É um exercício com dados fictícios: o resultado não demonstra causalidade nem retorno real por canal.

## Arquivos

- [Notebook de publicidade](Analise_ROI.ipynb): código, gráficos e modelo.
- [Base de publicidade](Gastos_Publicidade_MelhoresCompras.csv): dados usados no notebook.
- [Base de vendas PetShop](PetShop_1.xlsx): planilha utilizada no projeto.
- [Documento do painel](Power_BI_pet_shop.docx): apresentação do trabalho em Power BI.
- [Questões respondidas](analise_petshop_questoes_respondidas.docx): análise das vendas.

## Como consultar

O notebook foi preparado para o Google Colab e pede o upload da base de publicidade. Os gráficos e resultados também podem ser vistos na prévia do GitHub.

**Ferramentas:** Python (Pandas, NumPy, Matplotlib, Seaborn e Scikit-learn), Power BI e Excel.
