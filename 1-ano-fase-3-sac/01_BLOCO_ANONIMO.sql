SET SERVEROUTPUT ON;
DECLARE
  CURSOR cur_sac IS
    SELECT
      s.nr_sac,
      s.dt_abertura_sac,
      s.hr_abertura_sac,
      s.tp_sac,
      p.cd_produto,
      p.ds_produto,
      p.vl_unitario,
      p.vl_perc_lucro,
      c.nr_cliente,
      c.nm_cliente,
      e.sg_estado,
      e.nm_estado
    FROM
      mc_sgv_sac s
    JOIN
      mc_produto p ON s.cd_produto = p.cd_produto
    JOIN
      mc_cliente c ON s.nr_cliente = c.nr_cliente
    JOIN
      mc_end_cli ec ON c.nr_cliente = ec.nr_cliente
    JOIN
      mc_logradouro l ON ec.cd_logradouro_cli = l.cd_logradouro
    JOIN
      mc_bairro b ON l.cd_bairro = b.cd_bairro
    JOIN
      mc_cidade ci ON b.cd_cidade = ci.cd_cidade
    JOIN
      mc_estado e ON ci.sg_estado = e.sg_estado;

  TYPE tipo_sac_array IS TABLE OF VARCHAR2(50);
  v_tipo_sac tipo_sac_array;

  v_nr_sac mc_sgv_sac.nr_sac%TYPE;
  v_dt_abertura_sac mc_sgv_sac.dt_abertura_sac%TYPE;
  v_hr_abertura_sac mc_sgv_sac.hr_abertura_sac%TYPE;
  v_tp_sac mc_sgv_sac.tp_sac%TYPE;
  v_cd_produto mc_produto.cd_produto%TYPE;
  v_ds_produto mc_produto.ds_produto%TYPE;
  v_vl_unitario mc_produto.vl_unitario%TYPE;
  v_vl_perc_lucro mc_produto.vl_perc_lucro%TYPE;
  v_nr_cliente mc_cliente.nr_cliente%TYPE;
  v_nm_cliente mc_cliente.nm_cliente%TYPE;
  v_sg_estado mc_estado.sg_estado%TYPE;
  v_nm_estado mc_estado.nm_estado%TYPE;
  v_ds_tipo_classificacao_sac VARCHAR2(50);
  v_vl_unitario_lucro_produto NUMBER;
  v_vl_icms_produto NUMBER := 0;


BEGIN
  OPEN cur_sac;
  LOOP
    FETCH cur_sac INTO v_nr_sac, v_dt_abertura_sac, v_hr_abertura_sac, v_tp_sac, v_cd_produto, v_ds_produto, v_vl_unitario, v_vl_perc_lucro, v_nr_cliente, v_nm_cliente, v_sg_estado, v_nm_estado;
    EXIT WHEN cur_sac%NOTFOUND;

    CASE v_tp_sac
      WHEN 'S' THEN v_ds_tipo_classificacao_sac := 'SUGESTÃO';
      WHEN 'D' THEN v_ds_tipo_classificacao_sac := 'DÚVIDA';
      WHEN 'E' THEN v_ds_tipo_classificacao_sac := 'ELOGIO';
      ELSE v_ds_tipo_classificacao_sac := 'CLASSIFICAÇÃO INVÁLIDA';
    END CASE;

    v_vl_unitario_lucro_produto := (v_vl_perc_lucro / 100) * v_vl_unitario;

      END LOOP;
  CLOSE cur_sac;
  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Dados processados e inseridos com sucesso!');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
    ROLLBACK;
END;
/