# Identify the hierarchy level of each IPCA component

Adds two columns to the output of
[`get_ipca()`](https://analisemacropro.github.io/nucleos/reference/get_ipca.md):
`snipc`, the SNIPC code that prefixes each description (1 digit for
groups, 2 for subgroups, 4 for items and 7 for sub-items), and `group`,
the hierarchy level as a label ("Geral", "Grupo", "Subgrupo", "Item" or
"Subitem"). The `group` column is what the core functions use to pick
items
([`core_ma()`](https://analisemacropro.github.io/nucleos/reference/core_ma.md),
[`core_ms()`](https://analisemacropro.github.io/nucleos/reference/core_ms.md))
or sub-items
([`core_p55()`](https://analisemacropro.github.io/nucleos/reference/core_p55.md),
[`core_difusao()`](https://analisemacropro.github.io/nucleos/reference/core_difusao.md)).

## Usage

``` r
group_desc(data)
```

## Arguments

- data:

  Output from
  [`get_ipca()`](https://analisemacropro.github.io/nucleos/reference/get_ipca.md)
  (a tibble, or the list returned with `unite = FALSE`).

## Value

Tibble (or list of tibbles) with the new columns `snipc` and `group`.


## Examples

``` r
if (FALSE) { # \dontrun{
library(magrittr)
my_df <- get_ipca(table = 7060, period = "last") %>%
group_desc()
} # }
```
