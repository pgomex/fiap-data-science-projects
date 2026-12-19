-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2025-08-24 14:10:27 BRT
--   site:      Oracle Database 11g
--   tipo:      Oracle Database 11g

CREATE TABLE DIM_CATEGORIA 
    ( 
     sk_categoria             NUMBER (10)  NOT NULL , 
     nome                     VARCHAR2 (100)  NOT NULL , 
     descricao                VARCHAR2 (200)  NOT NULL , 
     segmento                 VARCHAR2 (50)  NOT NULL , 
     subcategoria             VARCHAR2 (50) , 
     prioridade_abastecimento VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE DIM_CATEGORIA 
    ADD CONSTRAINT CK_PRIORIDADE_ABASTECIMENTO 
    CHECK ("PRIORIDADE_ABASTECIMENTO" IN ('alta', 'média', 'baixa'))
;
ALTER TABLE DIM_CATEGORIA 
    ADD CONSTRAINT DIM_CATEGORIA_PK PRIMARY KEY ( sk_categoria ) ;

CREATE TABLE DIM_CENTRO_DISTRIBUICAO 
    ( 
     sk_centro_distribuicao   NUMBER (10)  NOT NULL , 
     nome                     VARCHAR2 (100)  NOT NULL , 
     estado                   VARCHAR2 (50)  NOT NULL , 
     cidade                   VARCHAR2 (100)  NOT NULL , 
     bairro                   VARCHAR2 (100)  NOT NULL , 
     capacidade_armazenamento NUMBER (10,2)  NOT NULL 
    ) 
;

ALTER TABLE DIM_CENTRO_DISTRIBUICAO 
    ADD CONSTRAINT DIM_CENTRO_DISTRIBUICAO_PK PRIMARY KEY ( sk_centro_distribuicao ) ;

CREATE TABLE DIM_FORNECEDOR 
    ( 
     sk_fornecedor            NUMBER (10)  NOT NULL , 
     nome                     VARCHAR2 (255)  NOT NULL , 
     estado                   VARCHAR2 (50)  NOT NULL , 
     cidade                   VARCHAR2 (100)  NOT NULL , 
     bairro                   VARCHAR2 (100)  NOT NULL , 
     tempo_medio_entrega_dias NUMBER (5)  NOT NULL , 
     confiabilidade           NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE DIM_FORNECEDOR 
    ADD CONSTRAINT CK_CONFIABILIDADE 
    CHECK ("CONFIABILIDADE" BETWEEN 1 AND 10)
;
ALTER TABLE DIM_FORNECEDOR 
    ADD CONSTRAINT DIM_FORNECEDOR_PK PRIMARY KEY ( sk_fornecedor ) ;

CREATE TABLE DIM_PRODUTO 
    ( 
     sk_produto        NUMBER (10)  NOT NULL , 
     nome              VARCHAR2 (255)  NOT NULL , 
     marca             VARCHAR2 (100)  NOT NULL , 
     cor               VARCHAR2 (30)  NOT NULL , 
     dimensoes_fisicas VARCHAR2 (100)  NOT NULL , 
     SKU               VARCHAR2 (50)  NOT NULL 
    ) 
;

ALTER TABLE DIM_PRODUTO 
    ADD CONSTRAINT DIM_PRODUTO_PK PRIMARY KEY ( sk_produto ) ;

CREATE TABLE DIM_TEMPO 
    ( 
     sk_tempo       NUMBER (10)  NOT NULL , 
     data           TIMESTAMP WITH LOCAL TIME ZONE  NOT NULL , 
     dia            NUMBER (2)  NOT NULL , 
     mes            VARCHAR2 (15)  NOT NULL , 
     ano            NUMBER (4)  NOT NULL , 
     semestre       NUMBER (1)  NOT NULL , 
     trimestre      NUMBER (1)  NOT NULL , 
     semana_do_ano  NUMBER (2)  NOT NULL , 
     feriado        CHAR (1)  NOT NULL , 
     evento_sazonal VARCHAR2 (100) , 
     dia_da_semana  VARCHAR2 (15)  NOT NULL , 
     promocao       CHAR (1)  NOT NULL 
    ) 
;

ALTER TABLE DIM_TEMPO 
    ADD CONSTRAINT DIM_TEMPO_PK PRIMARY KEY ( sk_tempo ) ;

CREATE TABLE FTO_ESTOQUE 
    ( 
     sk_categoria           NUMBER (10)  NOT NULL , 
     sk_centro_distribuicao NUMBER (10)  NOT NULL , 
     sk_tempo               NUMBER (10)  NOT NULL , 
     sk_produto             NUMBER (10)  NOT NULL , 
     sk_fornecedor          NUMBER (10)  NOT NULL , 
     quantidade_reposicao   NUMBER (10,2) , 
     quantidade             NUMBER (10,2) , 
     quantidade_minima      NUMBER (10,2) , 
     valor_estoque          NUMBER (10,2) , 
     quantidade_vendida     NUMBER (10,2) , 
     valor_venda            NUMBER (10,2) 
    ) 
;

ALTER TABLE FTO_ESTOQUE 
    ADD CONSTRAINT FTO_ESTOQUE_PK PRIMARY KEY ( sk_categoria, sk_centro_distribuicao, sk_tempo, sk_produto, sk_fornecedor ) ;

ALTER TABLE FTO_ESTOQUE 
    ADD CONSTRAINT DIM_CATEGORIA_FK FOREIGN KEY 
    ( 
     sk_categoria
    ) 
    REFERENCES DIM_CATEGORIA 
    ( 
     sk_categoria
    ) 
;

ALTER TABLE FTO_ESTOQUE 
    ADD CONSTRAINT DIM_CENTRO_DISTRIBUICAO_FK FOREIGN KEY 
    ( 
     sk_centro_distribuicao
    ) 
    REFERENCES DIM_CENTRO_DISTRIBUICAO 
    ( 
     sk_centro_distribuicao
    ) 
;

ALTER TABLE FTO_ESTOQUE 
    ADD CONSTRAINT DIM_FORNECEDOR_FK FOREIGN KEY 
    ( 
     sk_fornecedor
    ) 
    REFERENCES DIM_FORNECEDOR 
    ( 
     sk_fornecedor
    ) 
;

ALTER TABLE FTO_ESTOQUE 
    ADD CONSTRAINT DIM_PRODUTO_FK FOREIGN KEY 
    ( 
     sk_produto
    ) 
    REFERENCES DIM_PRODUTO 
    ( 
     sk_produto
    ) 
;

ALTER TABLE FTO_ESTOQUE 
    ADD CONSTRAINT DIM_TEMPO_FK FOREIGN KEY 
    ( 
     sk_tempo
    ) 
    REFERENCES DIM_TEMPO 
    ( 
     sk_tempo
    ) 
;



-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                             6
-- CREATE INDEX                             0
-- ALTER TABLE                             13
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
