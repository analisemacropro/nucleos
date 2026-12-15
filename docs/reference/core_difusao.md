# Computes the IPCA diffusion index

Share (\\ Section 2.6 of BCB's Technical Note 57 (Dec/2025). Weights are
not used and only sub-items actually surveyed in the month (non-missing
change) are counted.

## Usage

``` r
core_difusao(data, change, date)
```

## Arguments

- data:

  Dataframe object with inflation sub-items data.

- change:

  A string with the column name of the percentage change of the
  inflation sub-items.

- date:

  A string with the name of the date column.

## Value

Diffusion index tibble.


## Examples

``` r
if (FALSE) { # \dontrun{
library(magrittr)
library(dplyr)

ipca_difusao <- get_ipca(period = "all") %>%
group_desc() %>%
dplyr::filter(group == "Subitem") %>%
core_difusao(., "pct_change", "date")
} # }
```
