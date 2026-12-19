# Modelagem de dados para Oracle e SQL Server

Trabalho em grupo da FIAP, 2º ano, Fase 3. O modelo do e-commerce fictício Melhores Compras organiza uma pesquisa de satisfação nas entregas, relacionando as respostas a dimensões como produto, cliente, tempo e centro de distribuição.

- [Diagrama atualizado](../fase-2-modelagem-dados/Modelo_Dimensional_Atualizado.pdf): mantido em um único lugar, na pasta de modelagem.
- [DDL para Oracle](cria-oracle.sql) e [DDL para SQL Server](cria-sqlserver.sql): versões revisadas, contendo apenas criação de tabelas e restrições.

## O que foi revisado

Na versão original de SQL Server, o comando que cria `DIM_MC_BAIRRO` estava no arquivo de remoção. Ele foi movido para antes da criação da chave dessa tabela. Os nomes longos de colunas foram abreviados nas duas versões, inclusive nas chaves estrangeiras, para manter o mesmo modelo e acomodar ambientes Oracle com limite de 30 bytes para identificadores. Comentários gerados que descreviam colunas incorretamente, rotinas de remoção e o arquivo de configuração do Azure ficaram fora.

A revisão estática conferiu **17 tabelas, 17 chaves primárias e 16 chaves estrangeiras** nas duas versões, incluindo se as colunas existem e se as referências apontam para as chaves corretas. Os scripts **não foram executados** no Oracle nem no SQL Server nesta revisão. Use um esquema vazio de teste se for experimentar. Nenhum registro ou credencial acompanha o material.
