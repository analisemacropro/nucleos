# Changelog

## nucleos 0.1.0

Atualização para a metodologia consolidada da Nota Técnica nº 57 do
Banco Central do Brasil (dez/2025), “Núcleos de inflação e outras séries
analíticas derivadas do IPCA: metodologia consolidada”. Documentação de
apoio em `docs_bcb/`.

### Novas funções

- [`core_p55()`](https://analisemacropro.github.io/nucleos/reference/core_p55.md):
  núcleo Percentil 55 (variação do subitem no 55º percentil da
  distribuição ponderada).
- [`core_difusao()`](https://analisemacropro.github.io/nucleos/reference/core_difusao.md):
  índice de difusão (% de subitens com variação positiva).

### Novos agregados em `core_adhoc()`

- `"exfe"`: núcleo EX-Food and Energy (exclui alimentação no domicílio
  exceto bebidas alcoólicas, combustíveis e energia, óleo lubrificante e
  combustíveis de veículos).
- `"ex3_servicos"` e `"ex3_industriais"`: componentes de serviços e de
  bens industriais do EX3 (antes chamados “serviços subjacente” e
  “industriais núcleo”).

### Correções

- [`core_ma()`](https://analisemacropro.github.io/nucleos/reference/core_ma.md):
  o item que cruza o corte superior de 80% agora entra com peso parcial
  (80 − peso acumulado anterior), conforme a etapa (iv) da NT 57. Antes
  era descartado inteiro. Itens sem variação no mês são ignorados e os
  cortes são calculados sobre o peso total disponível no mês. Novo
  argumento `trim`.
- [`core_dp()`](https://analisemacropro.github.io/nucleos/reference/core_dp.md):
  a janela de 48 meses do desvio-padrão termina em t−1 (antes incluía o
  mês corrente), como na seção 2.2 da NT 57, e os itens 8101/8104
  recebem as proxies da Tabela 4 nas janelas que cruzam jan/2020.
  Validado contra a série 16122 do SGS (100% dos meses desde jan/2020).
- [`core_ms()`](https://analisemacropro.github.io/nucleos/reference/core_ms.md):
  a suavização dos 9 itens passa a usar a média geométrica mensal dos
  últimos 12 meses (antes dividia o acumulado em 12 meses por 12).
  Validado contra a série 4466 do SGS.
- [`get_ipca()`](https://analisemacropro.github.io/nucleos/reference/get_ipca.md):
  a checagem de conexão passa a consultar um endpoint real do SIDRA (a
  raiz da API responde 403 e fazia a função abortar).
- [`core_ms()`](https://analisemacropro.github.io/nucleos/reference/core_ms.md)
  e
  [`core_dp()`](https://analisemacropro.github.io/nucleos/reference/core_dp.md):
  colunas de saída renomeadas para `ipca_ms` e `ipca_dp` (antes
  `core_ms` e `core_dp`), em linha com as demais funções.

### Infraestrutura

- `renv` removido (a versão 0.13.2 travava o R 4.6); dependências ficam
  só no `DESCRIPTION`.
- Workflow de CI migrado para `r-lib/actions@v2`.
- Vignette `metodologia` e site pkgdown reorganizado por tipo de série.

### Dados

- `ipca_classes_2020` e `ipca_classes_2012` ganham os vetores `exfe`,
  `ex3_servicos` e `ex3_industriais`.

## nucleos 0.0.1

- Versão inicial: EX0–EX3, MA, MS e DP.
