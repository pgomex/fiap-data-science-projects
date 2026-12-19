select
    cp.ds_categoria "Nome",
    count(ss.cd_produto) "Quantidade de chamados"
from mc_categoria_prod cp
left join mc_produto p on cp.cd_categoria = p.cd_categoria
left join mc_sgv_sac ss on ss.cd_produto = p.cd_produto
group by
    cp.ds_categoria