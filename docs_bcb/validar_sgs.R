suppressPackageStartupMessages({library(dplyr); library(magrittr); library(jsonlite)})
pkg <- "C:/Users/Dell/Dropbox/3. Clube AM/_Conjuntura_e_Previsao/nucleos"
docs <- file.path(pkg, "docs_bcb")

# Carrega o pacote (instale antes com remotes::install_local(pkg))
lib <- .libPaths()[1]  # biblioteca onde o nucleos está instalado

library(nucleos, lib.loc = lib)

# IPCA data: both structures (tables 1419 and 7060); DP needs 48 months before 2020
cat("Fetching SIDRA...\n")
ipca <- nucleos::get_ipca(table = c(1419, 7060), period = "all") %>% nucleos::group_desc()
cat("rows:", nrow(ipca), " dates:", as.character(range(ipca$date)), "\n")
items <- dplyr::filter(ipca, group == "Item")
subit <- dplyr::filter(ipca, group == "Subitem")

calc <- list(
  ex0  = nucleos::core_adhoc("ex0",  ipca, "pct_change", "weight", "code", "date"),
  ex1  = nucleos::core_adhoc("ex1",  ipca, "pct_change", "weight", "code", "date"),
  ex2  = nucleos::core_adhoc("ex2",  ipca, "pct_change", "weight", "code", "date"),
  ex3  = nucleos::core_adhoc("ex3",  ipca, "pct_change", "weight", "code", "date"),
  exfe = nucleos::core_adhoc("exfe", ipca, "pct_change", "weight", "code", "date"),
  ex3_serv = nucleos::core_adhoc("ex3_servicos", ipca, "pct_change", "weight", "code", "date"),
  ex3_ind  = nucleos::core_adhoc("ex3_industriais", ipca, "pct_change", "weight", "code", "date"),
  ma   = nucleos::core_ma(items, "pct_change", "weight", "date"),
  ms   = nucleos::core_ms(items, "pct_change", "weight", "code", "date"),
  p55  = nucleos::core_p55(subit, "pct_change", "weight", "date"),
  difusao = nucleos::core_difusao(subit, "pct_change", "date"),
  dp   = nucleos::core_dp(ipca, "pct_change", "weight", "code", "group", "date")
)

sgs <- function(name) {
  jsonlite::fromJSON(file.path(docs, paste0("sgs_", name, ".json"))) %>%
    dplyr::transmute(date = as.Date(data, "%d/%m/%Y"), sgs = as.numeric(valor))
}

res <- purrr::imap_dfr(calc, function(df, nm) {
  names(df)[2] <- "pkg"
  cmp <- dplyr::inner_join(df, sgs(nm), by = "date") %>%
    dplyr::mutate(diff = round(pkg - sgs, 2))
  dplyr::tibble(
    serie = nm, n = nrow(cmp), first = min(cmp$date), last = max(cmp$date),
    exact = mean(cmp$diff == 0), max_abs = max(abs(cmp$diff)),
    n_gt_001 = sum(abs(cmp$diff) > 0.01)
  )
})
print(res, n = 20)

# Show the mismatches above 0.01 p.p. for inspection
for (nm in names(calc)) {
  df <- calc[[nm]]; names(df)[2] <- "pkg"
  cmp <- dplyr::inner_join(df, sgs(nm), by = "date") %>% dplyr::mutate(diff = round(pkg - sgs, 2)) %>%
    dplyr::filter(abs(diff) > 0.01)
  if (nrow(cmp)) { cat("\n--", nm, "--\n"); print(cmp, n = 10) }
}
