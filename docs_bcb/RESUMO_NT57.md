# Nota Técnica BCB nº 57 (dez/2025) — resumo para o pacote `nucleos`

Fonte: `NT_57_202512.pdf` (texto extraído em `NT_57_202512.txt`), boxe do RPM mar/2026
(`rpm202603_boxe_metodologia_consolidada.pdf`).

## O que a nota faz

- Consolida em um documento a metodologia de 22 séries analíticas do IPCA calculadas pelo Depec.
- Introduz ajustes pontuais; resultados praticamente inalterados pós-2012.
- Séries históricas passam a começar em jan/1991 (MS: dez/1991; DP: jan/1995).
- Cria no SGS as séries **EX3 Serviços** (ex "serviços subjacente", cód. 29683) e
  **EX3 Industriais** (ex "industriais núcleo", cód. 29684).
- Séries antigas ficam congeladas em códigos novos (29666–29682); as novas usam os códigos
  já em vigor (Tabela 11, p. 28).

## Estruturas do IPCA (Tabela 1)

| Vigência | POF |
|---|---|
| jan/91–jul/99 | 1987–88 |
| ago/99–jun/06 | 1995–96 |
| jul/06–dez/11 | 2002–03 |
| jan/12–dez/19 | 2008–09 |
| jan/20–presente | 2017–18 |

## Núcleos por exclusão (agregação simples, seção 2.1)

- **EX0**: todos os livres exceto `11.Alimentação no domicílio` = serviços + bens industriais.
- **EX1**: IPCA cheio exceto os itens 1101, 1103, 1104, 1105, 1106, 1107, 1108, 1110, 1111,
  1113, 2201 (combustíveis domésticos) e 5104 (combustíveis veículos).
- **EX2**: núcleo dos livres = núcleo de alimentação no domicílio + núcleo de serviços +
  núcleo de bens industriais (critérios nos boxes RI set/2016 e jun/2018).
- **EX3**: EX2 sem o componente de alimentação no domicílio.
- **EX-FE**: IPCA exceto `11` (menos bebidas alcoólicas), `22.Combustíveis e energia`,
  `5102007.Óleo lubrificante` e `5104.Combustíveis (veículos)`.
- Composição de EX0/EX1/EX2/EX3/EX-FE **não mudou** nesta consolidação (seção 3.1).

### Regra do vetor de agregação (2.1.2)

- Vetor só com 0/1 (soma de componentes, nunca subtração do índice geral).
- Componente entra no nível hierárquico mais alto possível (se todos os subitens de um item
  entram, usa-se o item).
- Isso importa porque IBGE publica variações com 2 casas e pesos com 4 casas: representações
  diferentes dão resultados ligeiramente diferentes.
- Vetores completos estão em `Vetores_NT_57.xlsx` (Anexo III) — **arquivo não localizado em
  URL pública; a API do BCB lista só o PDF**.

## Núcleos estatísticos

- **MA** (2.3): ordena itens por variação, apara 20% do peso em cada cauda, corrige o peso
  dos itens limítrofes e pondera o restante (pesos renormalizados). Nível: **item**.
- **MS** (2.4): mesmas 5 etapas do MA, mas 9 itens recebem a média dos últimos 12 meses:
  2201, 2202, 5101, 5104, 7101, 7202, 8101, 8104, 9101 (Tabela 5 dá os códigos por estrutura).
  Proxies para transições de estrutura nas Tabelas 6–8 (usadas só nos 11 primeiros meses).
- **DP** (2.2): desvio-padrão da diferença item − IPCA em janela de 48 meses (denominador 47);
  peso ajustado ∝ peso original / volatilidade; núcleo = média ponderada. Nível: **item**.
  Proxies de transição nas Tabelas 2–4 (usadas só nos 48 primeiros meses da nova estrutura).
- **P55** (2.5): variação do subitem no 55º percentil da distribuição ponderada pelos pesos dos
  **subitens**. Percentil 55 escolhido por minimizar o viés frente ao IPCA cheio.
- **Difusão** (2.6): % de **subitens** com variação > 0, sem ponderação, só subitens
  efetivamente pesquisados no mês.
- Ago–set/1991: IBGE divulgou só o acumulado em set/91; a nota atribui a média geométrica a
  ambos os meses (2.7).

## Alterações relevantes (seção 3)

- `12.Alimentação fora do domicílio` reclassificado de bens industriais para serviços no
  período pré-2012.
- `6201005.Aparelho ortodôntico` uniformizado como serviço/não comercializável.
- Vários ajustes em duráveis/semiduráveis/não duráveis (COICOP 2018).
- MA, P55 e difusão: metodologia inalterada; MS: dif. máx. 0,01 p.p.; DP: revisão das proxies
  de transição e do tratamento de 1991.

## O que foi feito no pacote (v0.1.0, out/2026)

- Novos: `core_p55()`, `core_difusao()`, e `core_adhoc()` aceita `"exfe"`,
  `"ex3_servicos"`, `"ex3_industriais"`.
- `core_ma()`: item que cruza os 80% entra com peso parcial (etapa iv da NT).
- `core_ms()`: suavização = média geométrica mensal dos últimos 12 meses.
- `get_ipca()`: checagem de conexão num endpoint real (a raiz do SIDRA responde 403).
- Saídas de MS/DP renomeadas para `ipca_ms`/`ipca_dp`.

### Validação contra o SGS (jan/2020–set/2026, script `validar_sgs.R`)

| Série | Meses exatos | Dif. máx. |
|---|---|---|
| EX-FE, EX3 Serviços, MA, MS, DP, P55, Difusão | 100% | 0,00 |
| EX0, EX1, EX2, EX3, EX3 Industriais | 91–98% | 0,01 |

O DP só bateu depois de duas correções: janela do desvio-padrão em t−48..t−1 (a NT diz
"próprio mês e os 48 meses anteriores") e proxies da Tabela 4 para 8101/8104.

As diferenças de 0,01 nos núcleos por exclusão vêm do nível de agregação: a NT soma no
nível hierárquico mais alto possível, e o pacote soma subitens/itens das listas. Para
zerar, seria preciso o `Vetores_NT_57.xlsx`.

### Pendências

- Estrutura pré-2012 (tabelas SIDRA anteriores à 1419) e séries longas desde 1991
  não cobertas; as proxies das Tabelas 2–3 e 6–7 não foram implementadas.
- `core_ms()` não usa as proxies da Tabela 8, então jan–nov/2020 só saem se a
  série for calculada com as duas tabelas concatenadas (sem ajuste de 8101/8104).
- Códigos SGS para validação: EX0 11427, EX1 16121, EX2 27838, EX3 27839, MA 11426,
  MS 4466, DP 16122, P55 28750, EX-FE 28751, Difusão 21379, EX3 Serviços 29683,
  EX3 Industriais 29684.
