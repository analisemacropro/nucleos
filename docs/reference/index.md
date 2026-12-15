# Package index

## Coleta e preparação dos dados

Baixa o IPCA desagregado do SIDRA/IBGE e identifica os níveis
hierárquicos.

- [`get_ipca()`](https://analisemacropro.github.io/nucleos/reference/get_ipca.md)
  : Fetch disaggregated IPCA data from SIDRA/IBGE
- [`group_desc()`](https://analisemacropro.github.io/nucleos/reference/group_desc.md)
  : Identify the hierarchy level of each IPCA component

## Núcleos por exclusão e agregações

EX0, EX1, EX2, EX3, EX-FE, EX3 Serviços e EX3 Industriais.

- [`core_adhoc()`](https://analisemacropro.github.io/nucleos/reference/core_adhoc.md)
  : Computes core inflation using the exclusion method (IPCA-EX0, EX1,
  EX2, EX3, EX-FE)

## Núcleos estatísticos

Médias aparadas, dupla ponderação e percentil 55.

- [`core_ma()`](https://analisemacropro.github.io/nucleos/reference/core_ma.md)
  : Computes core inflation using the non-smoothed trimmed means method
  (IPCA-MA)
- [`core_ms()`](https://analisemacropro.github.io/nucleos/reference/core_ms.md)
  : Computes core inflation using the smoothed trimmed means method
  (IPCA-MS)
- [`core_dp()`](https://analisemacropro.github.io/nucleos/reference/core_dp.md)
  : Computes core inflation using the double weight method (IPCA-DP)
- [`core_p55()`](https://analisemacropro.github.io/nucleos/reference/core_p55.md)
  : Computes core inflation using the weighted percentile method
  (IPCA-P55)

## Difusão

- [`core_difusao()`](https://analisemacropro.github.io/nucleos/reference/core_difusao.md)
  : Computes the IPCA diffusion index

## Classificações do IPCA

Vetores de componentes usados em cada série, por estrutura do IPCA.

- [`ipca_classes_2020`](https://analisemacropro.github.io/nucleos/reference/ipca_classes_2020.md)
  : IPCA/IBGE classifications (December/2019 Quarterly Inflation Report
  from BCB).
- [`ipca_classes_2012`](https://analisemacropro.github.io/nucleos/reference/ipca_classes_2012.md)
  : IPCA/IBGE classifications (December/2011 Quarterly Inflation Report
  from BCB).

## Utilitários

- [`` `%>%` ``](https://analisemacropro.github.io/nucleos/reference/pipe.md)
  : Pipe operator
