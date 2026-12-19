-- Gerado por Oracle SQL Developer Data Modeler 23.1.0.087.0806
--   em:        2024-09-05 18:00:55 BRT
--   site:      Oracle Database 11g
--   tipo:      Oracle Database 11g


/*
DROP TABLE mc_bairro CASCADE CONSTRAINTS;

DROP TABLE mc_categoria_prod CASCADE CONSTRAINTS;

DROP TABLE mc_cidade CASCADE CONSTRAINTS;

DROP TABLE mc_cli_fisica CASCADE CONSTRAINTS;

DROP TABLE mc_cli_juridica CASCADE CONSTRAINTS;

DROP TABLE mc_cliente CASCADE CONSTRAINTS;

DROP TABLE mc_depto CASCADE CONSTRAINTS;

DROP TABLE mc_end_cli CASCADE CONSTRAINTS;

DROP TABLE mc_end_func CASCADE CONSTRAINTS;

DROP TABLE mc_estado CASCADE CONSTRAINTS;

DROP TABLE mc_funcionario CASCADE CONSTRAINTS;

DROP TABLE mc_logradouro CASCADE CONSTRAINTS;

DROP TABLE mc_produto CASCADE CONSTRAINTS;

DROP TABLE mc_produto_video CASCADE CONSTRAINTS;

DROP TABLE mc_sgv_sac CASCADE CONSTRAINTS;

DROP TABLE mc_status_sac CASCADE CONSTRAINTS;

DROP TABLE mc_vd_classificacao CASCADE CONSTRAINTS;

DROP TABLE mc_vd_visualizacao CASCADE CONSTRAINTS;

DROP SEQUENCE sq_bairro_sequence;

DROP SEQUENCE sq_categoria_sequence;

DROP SEQUENCE sq_cidade_sequence;

DROP SEQUENCE sq_cliente_sequence;

DROP SEQUENCE sq_depto_sequence;

DROP SEQUENCE sq_func_sequence;

DROP SEQUENCE sq_logradouro_sequence;

DROP SEQUENCE sq_produto_sequence;

DROP SEQUENCE sq_sac_sequence;

DROP SEQUENCE sq_status_sac_sequence;
*/
-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE SEQUENCE sq_bairro_sequence
INCREMENT BY 1
START WITH 1
MAXVALUE 99999999
NOCACHE
NOCYCLE;

CREATE TABLE mc_bairro (
    cd_bairro      NUMBER(8) DEFAULT sq_bairro_sequence.NEXTVAL NOT NULL,
    cd_cidade      NUMBER(8) NOT NULL,
    nm_bairro      VARCHAR2(45),
    nm_zona_bairro VARCHAR2(20)
);

ALTER TABLE mc_bairro ADD CONSTRAINT mc_bairro_pk PRIMARY KEY ( cd_bairro );

CREATE SEQUENCE sq_categoria_sequence
INCREMENT BY 1
START WITH 1
MAXVALUE 999
NOCACHE
NOCYCLE;

CREATE TABLE mc_categoria_prod (
    cd_categoria NUMBER(3) DEFAULT sq_categoria_sequence.NEXTVAL NOT NULL,
    tp_categoria CHAR(1) NOT NULL,
    ds_categoria VARCHAR2(500) NOT NULL,
    dt_inicio    DATE NOT NULL,
    dt_termino   DATE,
    st_categoria CHAR(1) NOT NULL
);

ALTER TABLE mc_categoria_prod
    ADD CONSTRAINT ck_st_categoria CHECK ( st_categoria IN ( 'A', 'I' ) );

ALTER TABLE mc_categoria_prod ADD CONSTRAINT mc_categoria_prod_pk PRIMARY KEY ( cd_categoria );

ALTER TABLE mc_categoria_prod ADD CONSTRAINT un_ds_categoria UNIQUE ( ds_categoria );

CREATE SEQUENCE sq_cidade_sequence
INCREMENT BY 1
START WITH 1
MAXVALUE 99999999
NOCACHE
NOCYCLE;

CREATE TABLE mc_cidade (
    cd_cidade NUMBER(8) DEFAULT sq_cidade_sequence.NEXTVAL NOT NULL,
    sg_estado CHAR(2) NOT NULL,
    nm_cidade VARCHAR2(60) NOT NULL,
    cd_ibge   NUMBER(8),
    nr_ddd    NUMBER(3)
);

ALTER TABLE mc_cidade ADD CONSTRAINT mc_cidade_pk PRIMARY KEY ( cd_cidade );

CREATE TABLE mc_cli_fisica (
    nr_cliente        NUMBER(3) NOT NULL,
    dt_nascimento     DATE NOT NULL,
    fl_sexo_biologico CHAR(1) NOT NULL,
    nr_cpf            NUMBER(11) NOT NULL,
    ds_genero         VARCHAR2(10)
);

ALTER TABLE mc_cli_fisica ADD CONSTRAINT mc_cli_fisica_pk PRIMARY KEY ( nr_cliente );

ALTER TABLE mc_cli_fisica ADD CONSTRAINT un_cpf_cliente UNIQUE ( nr_cpf );

CREATE TABLE mc_cli_juridica (
    nr_cliente   NUMBER(3) NOT NULL,
    nr_cnpj      NUMBER(14) NOT NULL,
    dt_fundacao  DATE,
    nr_inscr_est NUMBER(9)
);

ALTER TABLE mc_cli_juridica ADD CONSTRAINT mc_cli_juridica_pk PRIMARY KEY ( nr_cliente );

ALTER TABLE mc_cli_juridica ADD CONSTRAINT un_nr_cnpj UNIQUE ( nr_cnpj );

CREATE SEQUENCE sq_cliente_sequence
INCREMENT BY 1
START WITH 1
MAXVALUE 999
NOCACHE
NOCYCLE;

CREATE TABLE mc_cliente (
    nr_cliente      NUMBER(3) DEFAULT sq_cliente_sequence.NEXTVAL NOT NULL,
    nm_cliente      VARCHAR2(50) NOT NULL,
    qt_estrelas     NUMBER(5),
    vl_medio_compra NUMBER(8, 2),
    st_cliente      CHAR(1),
    nm_login        VARCHAR2(20) NOT NULL,
    ds_senha        VARCHAR2(10) NOT NULL
);

ALTER TABLE mc_cliente ADD CONSTRAINT mc_cliente_pk PRIMARY KEY ( nr_cliente );

CREATE SEQUENCE sq_depto_sequence
INCREMENT BY 1
START WITH 1
MAXVALUE 999
NOCACHE
NOCYCLE;

CREATE TABLE mc_depto (
    cd_depto NUMBER(3) DEFAULT sq_depto_sequence.NEXTVAL NOT NULL,
    nm_depto VARCHAR2(100) NOT NULL,
    st_depto CHAR(1) NOT NULL
);

ALTER TABLE mc_depto ADD CONSTRAINT mc_depto_pk PRIMARY KEY ( cd_depto );

CREATE TABLE mc_end_cli (
    nr_cliente         NUMBER(3) NOT NULL,
    cd_logradouro      NUMBER(10) NOT NULL,
    nr_end             NUMBER(10) NOT NULL,
    ds_complemento_end VARCHAR2(50),
    dt_inicio          DATE,
    dt_termino         DATE,
    st_end             CHAR(1)
);

ALTER TABLE mc_end_cli ADD CONSTRAINT mc_end_cli_pk PRIMARY KEY ( nr_cliente,
                                                                  cd_logradouro );

CREATE TABLE mc_end_func (
    cd_funcionario     NUMBER(10) NOT NULL,
    cd_logradouro      NUMBER(10) NOT NULL,
    nr_end             NUMBER(10) NOT NULL,
    ds_complemento_end VARCHAR2(80),
    dt_inicio          DATE NOT NULL,
    dt_termino         DATE,
    st_end             CHAR(1) NOT NULL
);

ALTER TABLE mc_end_func ADD CONSTRAINT mc_end_func_pk PRIMARY KEY ( cd_funcionario,
                                                                    cd_logradouro );

CREATE TABLE mc_estado (
    sg_estado CHAR(2) NOT NULL,
    nm_estado VARCHAR2(30) NOT NULL
);

ALTER TABLE mc_estado ADD CONSTRAINT mc_estado_pk PRIMARY KEY ( sg_estado );

CREATE SEQUENCE sq_func_sequence
INCREMENT BY 1
START WITH 1
MAXVALUE 9999999999
NOCACHE
NOCYCLE;

CREATE TABLE mc_funcionario (
    cd_funcionario    NUMBER(10) DEFAULT sq_func_sequence.NEXTVAL NOT NULL,
    cd_depto          NUMBER(3) NOT NULL,
    cd_gerente        NUMBER(10) NOT NULL,
    nm_funcionario    VARCHAR2(160) NOT NULL,
    cpf_funcionario   NUMBER(11) NOT NULL,
    dt_nascimento     DATE NOT NULL,
    fl_sexo_biologico CHAR(1) NOT NULL,
    ds_genero         VARCHAR2(100),
    ds_cargo          VARCHAR2(80) NOT NULL,
    vl_salario        NUMBER(10, 2) NOT NULL,
    ds_telefone       NUMBER(11) NOT NULL,
    ds_email          VARCHAR2(80) NOT NULL,
    st_func           CHAR(1),
    dt_cadastramento  DATE,
    dt_desligamento   DATE
);

ALTER TABLE mc_funcionario
    ADD CONSTRAINT ck_vl_salario CHECK ( vl_salario >= 1412.00 );

ALTER TABLE mc_funcionario ADD CONSTRAINT mc_funcionario_pk PRIMARY KEY ( cd_funcionario );

ALTER TABLE mc_funcionario ADD CONSTRAINT un_func_cpf UNIQUE ( cpf_funcionario );

CREATE SEQUENCE sq_logradouro_sequence
INCREMENT BY 1
START WITH 1
MAXVALUE 9999999999
NOCACHE
NOCYCLE;

CREATE TABLE mc_logradouro (
    cd_logradouro NUMBER(10) DEFAULT sq_logradouro_sequence.NEXTVAL NOT NULL,
    cd_bairro     NUMBER(8) NOT NULL,
    nm_logradouro NUMBER(10) NOT NULL,
    nr_cep        NUMBER(8)
);

ALTER TABLE mc_logradouro ADD CONSTRAINT mc_logradouro_pk PRIMARY KEY ( cd_logradouro );

CREATE SEQUENCE sq_produto_sequence
INCREMENT BY 1
START WITH 1
MAXVALUE 9999999999
NOCACHE
NOCYCLE;

CREATE TABLE mc_produto (
    cd_produto        NUMBER(10) DEFAULT sq_produto_sequence.NEXTVAL NOT NULL,
    cd_categoria      NUMBER(3) NOT NULL,
    nr_cd_barras_prod VARCHAR2(50),
    ds_produto        VARCHAR2(80) NOT NULL,
    vl_unitario       NUMBER(8, 2) NOT NULL,
    tp_embalagem      VARCHAR2(15),
    st_produto        CHAR(1),
    vl_perc_lucro     NUMBER(8, 2),
    ds_completa_prod  VARCHAR2(400) NOT NULL
);

ALTER TABLE mc_produto ADD CONSTRAINT mc_produto_pk PRIMARY KEY ( cd_produto );

CREATE TABLE mc_produto_video (
    cd_video            NUMBER(3) GENERATED ALWAYS AS IDENTITY,
    cd_produto          NUMBER(10) NOT NULL,
    vd_cd_classificacao NUMBER(3) NOT NULL,
    prd_video           BLOB NOT NULL,
    st_video            CHAR(1) NOT NULL
);

ALTER TABLE mc_produto_video
    ADD CONSTRAINT ck_st_video CHECK ( st_video IN ( 'A', 'I' ) );

ALTER TABLE mc_produto_video ADD CONSTRAINT mc_produto_video_pk PRIMARY KEY ( cd_video );

CREATE SEQUENCE sq_sac_sequence
INCREMENT BY 1
START WITH 1
MAXVALUE 9999999999
NOCACHE
NOCYCLE;

CREATE TABLE mc_sgv_sac (
    nr_sac                   NUMBER(10) DEFAULT sq_sac_sequence.NEXTVAL NOT NULL,
    nr_cliente               NUMBER(3) NOT NULL,
    cd_produto               NUMBER(10) NOT NULL,
    cd_funcionario           NUMBER(10) NOT NULL,
    cd_status                NUMBER(3) NOT NULL,
    ds_detalhada_sac         CLOB NOT NULL,
    dthr_abertura_sac        DATE NOT NULL,
    dthr_atendimento         DATE,
    dthr_final_atendimento   DATE,
    hr_total_atendimento     NUMBER,
    ds_detalhada_retorno_sac CLOB,
    tp_sac                   CHAR(1) NOT NULL,
    nr_indice_satisfacao     NUMBER(2)
);

ALTER TABLE mc_sgv_sac
    ADD CONSTRAINT sac_ck_indice CHECK ( nr_indice_satisfacao >= 1
                                         AND nr_indice_satisfacao <= 10 );

ALTER TABLE mc_sgv_sac
    ADD CONSTRAINT sac_ck_tp_sac CHECK ( tp_sac IN ( 'S', 'R' ) );

ALTER TABLE mc_sgv_sac ADD CONSTRAINT mc_sgv_sac_pk PRIMARY KEY ( nr_sac );

CREATE SEQUENCE sq_status_sac_sequence
INCREMENT BY 1
START WITH 1
MAXVALUE 999
NOCACHE
NOCYCLE;

CREATE TABLE mc_status_sac (
    cd_status NUMBER(3) DEFAULT sq_status_sac_sequence.NEXTVAL NOT NULL,
    st_sac    CHAR(1) NOT NULL,
    ds_status VARCHAR2(100) NOT NULL
);

ALTER TABLE mc_status_sac ADD CONSTRAINT mc_status_sac_pk PRIMARY KEY ( cd_status );



CREATE TABLE mc_vd_classificacao (
    cd_classificacao NUMBER(3) GENERATED ALWAYS AS IDENTITY,
    ds_classificacao VARCHAR2(200) NOT NULL
);

ALTER TABLE mc_vd_classificacao ADD CONSTRAINT classificacao_pk PRIMARY KEY ( cd_classificacao );

CREATE TABLE mc_vd_visualizacao (
    cd_video        NUMBER(3) GENERATED ALWAYS AS IDENTITY,
    nr_cliente      NUMBER(3),
    dt_visualizacao DATE NOT NULL
);

ALTER TABLE mc_vd_visualizacao ADD CONSTRAINT mc_vd_visualizacao_pk PRIMARY KEY ( cd_video );

ALTER TABLE mc_end_func
    ADD CONSTRAINT func_mc_logr_fk FOREIGN KEY ( cd_logradouro )
        REFERENCES mc_logradouro ( cd_logradouro );

ALTER TABLE mc_logradouro
    ADD CONSTRAINT mc_bairro_fk FOREIGN KEY ( cd_bairro )
        REFERENCES mc_bairro ( cd_bairro );

ALTER TABLE mc_produto
    ADD CONSTRAINT mc_categoria_prod_fk FOREIGN KEY ( cd_categoria )
        REFERENCES mc_categoria_prod ( cd_categoria );

ALTER TABLE mc_bairro
    ADD CONSTRAINT mc_cidade_fk FOREIGN KEY ( cd_cidade )
        REFERENCES mc_cidade ( cd_cidade );

ALTER TABLE mc_vd_visualizacao
    ADD CONSTRAINT mc_cliente_fk FOREIGN KEY ( nr_cliente )
        REFERENCES mc_cliente ( nr_cliente );

ALTER TABLE mc_cli_juridica
    ADD CONSTRAINT mc_cliente_fk_pj FOREIGN KEY ( nr_cliente )
        REFERENCES mc_cliente ( nr_cliente );

ALTER TABLE mc_cli_fisica
    ADD CONSTRAINT mc_cliente_pf FOREIGN KEY ( nr_cliente )
        REFERENCES mc_cliente ( nr_cliente );

ALTER TABLE mc_end_cli
    ADD CONSTRAINT mc_end_cli_fk FOREIGN KEY ( nr_cliente )
        REFERENCES mc_cliente ( nr_cliente );

ALTER TABLE mc_end_cli
    ADD CONSTRAINT mc_end_cli_logr_fk FOREIGN KEY ( cd_logradouro )
        REFERENCES mc_logradouro ( cd_logradouro );

ALTER TABLE mc_end_func
    ADD CONSTRAINT mc_end_func_fk FOREIGN KEY ( cd_funcionario )
        REFERENCES mc_funcionario ( cd_funcionario );

ALTER TABLE mc_cidade
    ADD CONSTRAINT mc_estado_fk FOREIGN KEY ( sg_estado )
        REFERENCES mc_estado ( sg_estado );

ALTER TABLE mc_funcionario
    ADD CONSTRAINT mc_func_depto_fk FOREIGN KEY ( cd_depto )
        REFERENCES mc_depto ( cd_depto );

ALTER TABLE mc_funcionario
    ADD CONSTRAINT mc_func_fk FOREIGN KEY ( cd_gerente )
        REFERENCES mc_funcionario ( cd_funcionario );

ALTER TABLE mc_produto_video
    ADD CONSTRAINT mc_produto_fk FOREIGN KEY ( cd_produto )
        REFERENCES mc_produto ( cd_produto );

ALTER TABLE mc_vd_visualizacao
    ADD CONSTRAINT produto_video_fk FOREIGN KEY ( cd_video )
        REFERENCES mc_produto_video ( cd_video );

ALTER TABLE mc_sgv_sac
    ADD CONSTRAINT sac_mc_cliente_fk FOREIGN KEY ( nr_cliente )
        REFERENCES mc_cliente ( nr_cliente );

ALTER TABLE mc_sgv_sac
    ADD CONSTRAINT sac_mc_funcionario_fk FOREIGN KEY ( cd_funcionario )
        REFERENCES mc_funcionario ( cd_funcionario );

ALTER TABLE mc_sgv_sac
    ADD CONSTRAINT sac_mc_produto_fk FOREIGN KEY ( cd_produto )
        REFERENCES mc_produto ( cd_produto );

ALTER TABLE mc_sgv_sac
    ADD CONSTRAINT sac_mc_status_sac_fk FOREIGN KEY ( cd_status )
        REFERENCES mc_status_sac ( cd_status );

ALTER TABLE mc_produto_video
    ADD CONSTRAINT vd_class_fk FOREIGN KEY ( vd_cd_classificacao )
        REFERENCES mc_vd_classificacao ( cd_classificacao );