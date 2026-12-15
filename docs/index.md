# nucleos

O objetivo deste pacote é **calcular as medidas de núcleos de inflação**
divulgadas pelo Banco Central do Brasil a partir dos dados desagregados
do IPCA/IBGE. O pacote segue a metodologia consolidada da [Nota Técnica
nº 57 do BCB
(dez/2025)](https://www.bcb.gov.br/content/publicacoes/notastecnicas/NT_57_202512.pdf)
e contempla os núcleos por exclusão e estatísticos acompanhados pela
autoridade monetária (IPCA-EX0, EX1, EX2, EX3, EX-FE, MA, MS, DP e P55),
além dos agregados EX3 Serviços e EX3 Industriais e do índice de
difusão.

Este pacote desenvolvido em `R` e faz parte dos **cursos da [Análise
Macro](https://analisemacro.com.br/)**.

## Licença

Copyright 2021 Análise Macro. All rights reserved.

## Instalação

O pacote pode ser instalado através do [GitHub](https://github.com/) com
o `remotes`:

``` r

if(!require("remotes")) install.packages("remotes")
remotes::install_github("analisemacropro/nucleos")
```

## Funcionalidades

Resumo das principais funcionalidade do pacote:

| Tipo | Núcleo | Função |
|----|----|----|
| Exclusão | IPCA-EX0 | [`nucleos::core_adhoc()`](https://analisemacropro.github.io/nucleos/reference/core_adhoc.md) |
| Exclusão | IPCA-EX1 | [`nucleos::core_adhoc()`](https://analisemacropro.github.io/nucleos/reference/core_adhoc.md) |
| Exclusão | IPCA-EX2 | [`nucleos::core_adhoc()`](https://analisemacropro.github.io/nucleos/reference/core_adhoc.md) |
| Exclusão | IPCA-EX3 | [`nucleos::core_adhoc()`](https://analisemacropro.github.io/nucleos/reference/core_adhoc.md) |
| Exclusão | IPCA-EX-FE | [`nucleos::core_adhoc()`](https://analisemacropro.github.io/nucleos/reference/core_adhoc.md) |
| Exclusão | EX3 Serviços | [`nucleos::core_adhoc()`](https://analisemacropro.github.io/nucleos/reference/core_adhoc.md) |
| Exclusão | EX3 Industriais | [`nucleos::core_adhoc()`](https://analisemacropro.github.io/nucleos/reference/core_adhoc.md) |
| Média aparada | IPCA-MA | [`nucleos::core_ma()`](https://analisemacropro.github.io/nucleos/reference/core_ma.md) |
| Média aparada | IPCA-MS | [`nucleos::core_ms()`](https://analisemacropro.github.io/nucleos/reference/core_ms.md) |
| Dupla ponderação | IPCA-DP | [`nucleos::core_dp()`](https://analisemacropro.github.io/nucleos/reference/core_dp.md) |
| Percentil | IPCA-P55 | [`nucleos::core_p55()`](https://analisemacropro.github.io/nucleos/reference/core_p55.md) |
| Difusão | Difusão | [`nucleos::core_difusao()`](https://analisemacropro.github.io/nucleos/reference/core_difusao.md) |

## Utilização

Exemplos de utilização, primeiro colete os dados:

``` r

# Carregar pacotes para exemplos
library(nucleos)
library(dplyr)
library(magrittr)

# Coletar e tratar dados desagregados do IPCA
ipca_core <- nucleos::get_ipca(table = c(1419, 7060), period = "all") %>%
  nucleos::group_desc()

# Resultado
ipca_core
#> # A tibble: 81,561 × 8
#>    date       table  code desc                   pct_change   weight snipc group
#>    <date>     <chr> <dbl> <chr>                       <dbl>    <dbl> <chr> <chr>
#>  1 2012-01-01 1419   7169 Índice geral                 0.56 100      ""    Geral
#>  2 2012-01-01 1419   7170 1.Alimentação e bebid…       0.86  23.1    "1"   Grupo
#>  3 2012-01-01 1419   7171 11.Alimentação no dom…       0.68  15.2    "11"  Subg…
#>  4 2012-01-01 1419   7172 1101.Cereais, legumin…       5.44   0.822  "110… Item 
#>  5 2012-01-01 1419   7173 1101002.Arroz                1.32   0.505  "110… Subi…
#>  6 2012-01-01 1419   7175 1101051.Feijão - mula…      16.0    0.0216 "110… Subi…
#>  7 2012-01-01 1419   7176 1101052.Feijão - preto       5.42   0.0537 "110… Subi…
#>  8 2012-01-01 1419   7177 1101053.Feijão - maca…       1.17   0.0336 "110… Subi…
#>  9 2012-01-01 1419  12222 1101073.Feijão - cari…      15.1    0.207  "110… Subi…
#> 10 2012-01-01 1419  41128 1101075.Feijão - bran…      NA     NA      "110… Subi…
#> # ℹ 81,551 more rows
```

Calculando o IPCA-EX0:

``` r

# Núcleo IPCA-EX0
ipca_ex0 <- nucleos::core_adhoc(
  core   = "ex0", # pode ser também ex1, ex2, ex3, exfe, ex3_servicos, ex3_industriais
  data   = ipca_core,
  change = "pct_change",  # nome da coluna com variações mensais
  weight = "weight",      # nome da coluna dos pesos
  code   = "code",        # nome da coluna de identificação do código do elemento
  date   = "date"         # nome da coluna de datas
  )

# Resultado
ipca_ex0
#> # A tibble: 177 × 2
#>    date       ipca_ex0
#>    <date>        <dbl>
#>  1 2012-01-01     0.57
#>  2 2012-02-01     0.65
#>  3 2012-03-01     0.21
#>  4 2012-04-01     0.71
#>  5 2012-05-01     0.26
#>  6 2012-06-01    -0.1 
#>  7 2012-07-01     0.44
#>  8 2012-08-01     0.39
#>  9 2012-09-01     0.39
#> 10 2012-10-01     0.49
#> # ℹ 167 more rows
```

Exemplos para os demais núcleos (consulte a documentação das funções
para detalhes):

``` r

# Núcleo IPCA-MA
ipca_ma <- ipca_core  %>%
  dplyr::filter(group == "Item") %>%
  nucleos::core_ma(., "pct_change", "weight", "date")

# Núcleo IPCA-MS
ipca_ms <- ipca_core  %>%
  dplyr::filter(group == "Item") %>%
  nucleos::core_ms(., "pct_change", "weight", "code", "date")

# Núcleo IPCA-DP
ipca_dp <- ipca_core  %>%
  nucleos::core_dp(., "pct_change", "weight", "code", "group", "date")

# Núcleo IPCA-P55
ipca_p55 <- ipca_core  %>%
  dplyr::filter(group == "Subitem") %>%
  nucleos::core_p55(., "pct_change", "weight", "date")

# Índice de difusão
ipca_difusao <- ipca_core  %>%
  dplyr::filter(group == "Subitem") %>%
  nucleos::core_difusao(., "pct_change", "date")
```
