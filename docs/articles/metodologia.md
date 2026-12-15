# Metodologia dos núcleos de inflação do BCB

O pacote `nucleos` reproduz as séries analíticas do IPCA calculadas pelo
Banco Central do Brasil, seguindo a [Nota Técnica nº 57
(dez/2025)](https://www.bcb.gov.br/content/publicacoes/notastecnicas/NT_57_202512.pdf),
que consolidou a metodologia de 22 séries em um único documento. Este
guia resume o que cada função calcula e como o cálculo se liga ao texto
da nota.

## Dados

Tudo parte dos dados desagregados do IPCA no SIDRA/IBGE. A tabela 1419
cobre a estrutura de ponderação de jan/2012 a dez/2019 (POF 2008-2009) e
a tabela 7060 cobre a estrutura vigente desde jan/2020 (POF 2017-2018).
[`get_ipca()`](https://analisemacropro.github.io/nucleos/reference/get_ipca.md)
baixa a variação mensal e o peso de cada componente;
[`group_desc()`](https://analisemacropro.github.io/nucleos/reference/group_desc.md)
identifica o nível hierárquico (geral, grupo, subgrupo, item, subitem) a
partir do código SNIPC.

``` r

library(nucleos)
library(dplyr)

ipca <- get_ipca(table = c(1419, 7060), period = "all") %>%
  group_desc()
```

Os núcleos MS e DP precisam de histórico (12 e 48 meses), então para
cobrir os primeiros anos da estrutura 2020 é preciso baixar as duas
tabelas.

## Núcleos por exclusão (seção 2.1 da NT 57)

Uma série por exclusão é a média das variações dos componentes que a
compõem, ponderada pelos pesos originais do IPCA. A nota define cada
série por um vetor de agregação com 0s e 1s, incluindo cada componente
no nível hierárquico mais alto possível. Os vetores usados pelo pacote
estão em `ipca_classes_2020` e `ipca_classes_2012`.

| Série | Definição |
|----|----|
| EX0 | Preços livres exceto alimentação no domicílio (= serviços + bens industriais) |
| EX1 | IPCA exceto 10 itens de alimentos voláteis, combustíveis domésticos e de veículos |
| EX2 | Núcleos de alimentação no domicílio, serviços e bens industriais |
| EX3 | EX2 sem o componente de alimentação no domicílio |
| EX-FE | IPCA exceto alimentação no domicílio (salvo bebidas alcoólicas), combustíveis e energia, óleo lubrificante e combustíveis de veículos |
| EX3 Serviços | Componente de serviços do EX3 (antes “serviços subjacente”) |
| EX3 Industriais | Componente de bens industriais do EX3 (antes “industriais núcleo”) |

``` r

ex3 <- core_adhoc("ex3", ipca, "pct_change", "weight", "code", "date")
exfe <- core_adhoc("exfe", ipca, "pct_change", "weight", "code", "date")
ex3_serv <- core_adhoc("ex3_servicos", ipca, "pct_change", "weight", "code", "date")
```

## Médias aparadas: MA e MS (seções 2.3 e 2.4)

[`core_ma()`](https://analisemacropro.github.io/nucleos/reference/core_ma.md)
ordena os itens pela variação do mês, descarta 20% do peso acumulado em
cada cauda e calcula a média ponderada do que sobra. Os itens que cruzam
os cortes de 20% e 80% entram com a parte do peso que fica dentro do
intervalo.

[`core_ms()`](https://analisemacropro.github.io/nucleos/reference/core_ms.md)
faz o mesmo cálculo, mas antes substitui a variação de nove itens com
reajustes infrequentes (combustíveis domésticos e de veículos, energia
elétrica, transporte público, serviços pessoais, fumo, cursos regulares,
cursos diversos e comunicação) pela média geométrica dos últimos 12
meses.

``` r

itens <- filter(ipca, group == "Item")
ma <- core_ma(itens, "pct_change", "weight", "date")
ms <- core_ms(itens, "pct_change", "weight", "code", "date")
```

## Dupla ponderação: DP (seção 2.2)

[`core_dp()`](https://analisemacropro.github.io/nucleos/reference/core_dp.md)
reduz o peso dos itens mais voláteis. Para cada item, calcula o
desvio-padrão da diferença entre a sua variação e a do IPCA numa janela
de 48 meses; o peso original é dividido por essa volatilidade e
renormalizado. Como a janela cruza a mudança de estrutura de jan/2020,
os itens 8101 (Cursos regulares) e 8104 (Cursos diversos) recebem
proxies no período anterior, conforme a Tabela 4 da nota: o subitem
“Curso técnico” migrou de um item para o outro.

``` r

dp <- core_dp(ipca, "pct_change", "weight", "code", "group", "date")
```

## Percentil 55: P55 (seção 2.5)

[`core_p55()`](https://analisemacropro.github.io/nucleos/reference/core_p55.md)
ordena os subitens pela variação, acumula os pesos e devolve a variação
do subitem em que o peso acumulado atinge 55%. O BCB escolheu o
percentil 55 (e não a mediana) porque a distribuição das variações é
assimétrica à direita; a mediana subestima a inflação cheia.

``` r

subitens <- filter(ipca, group == "Subitem")
p55 <- core_p55(subitens, "pct_change", "weight", "date")
```

## Difusão (seção 2.6)

[`core_difusao()`](https://analisemacropro.github.io/nucleos/reference/core_difusao.md)
é a proporção de subitens com variação positiva no mês, sem ponderação,
contando só os subitens pesquisados no mês.

``` r

difusao <- core_difusao(subitens, "pct_change", "date")
```

## Validação

As séries calculadas foram comparadas com as oficiais do SGS/BCB entre
jan/2020 e set/2026. EX-FE, EX3 Serviços, MA, MS, DP, P55 e difusão
coincidem em todos os meses; os núcleos por exclusão diferem em no
máximo 0,01 p.p. em alguns meses, por arredondamento do nível de
agregação. O script da comparação está em `docs_bcb/validar_sgs.R` no
repositório.

Códigos do SGS: EX0 11427, EX1 16121, EX2 27838, EX3 27839, EX-FE 28751,
MA 11426, MS 4466, DP 16122, P55 28750, Difusão 21379, EX3 Serviços
29683, EX3 Industriais 29684.
