import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import altair as alt

dados = pd.read_csv('ocorrencias_sac.csv',
                    sep = ',',
                    decimal = ',',
                    encoding = 'utf-8')

dados[' data_ocorrencia'] = pd.to_datetime(dados[' data_ocorrencia'])

ocorrencias_por_dia = dados.groupby(' data_ocorrencia').size().reset_index(name='contagem')

plt.figure(figsize=(12, 6))
plt.bar(ocorrencias_por_dia[' data_ocorrencia'], ocorrencias_por_dia['contagem'])
plt.xlabel('Data da Ocorrência')
plt.ylabel('Quantidade de Ocorrências')
plt.title('Quantidade de Ocorrências por Dia')
plt.xticks(rotation=45, ha='right')
plt.tight_layout()
plt.show()