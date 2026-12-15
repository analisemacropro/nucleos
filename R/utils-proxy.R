#' Build proxies for the Jan/2020 IPCA structure change
#'
#' Internal helper. The IPCA structure in force since January 2020 (POF 2017-2018)
#' moved the sub-item "Curso técnico" from item 8104 (Cursos diversos) to item
#' 8101 (Cursos regulares). Cores that need a price-change history (MS and DP)
#' therefore cannot simply concatenate the two structures for these items. Tables
#' 4 and 8 of BCB's Technical Note 57 define proxies for the months before 2020:
#'
#' * 8101 Cursos regulares  = (+) 8101 (+) 8104002 Curso técnico
#' * 8104 Cursos diversos   = (+) 8104 (-) 8104002 Curso técnico
#'
#' Each proxy is the weighted mean of the listed components, using their original
#' weights and the indicated signs. The proxies are only meant to be used in the
#' months after the structure change (48 months for DP, 11 for MS).
#'
#' @param data Tibble with columns `date`, `pctc`, `weig` and `code` (SIDRA codes),
#'   covering all hierarchy levels so that the sub-item 8104002 (SIDRA 107680) is
#'   available.
#' @return The same tibble with `pctc` replaced by the proxy for items 8101
#'   (SIDRA 12427) and 8104 (SIDRA 107678) in months before January 2020. If the
#'   sub-item 8104002 is not in `data`, the input is returned unchanged.
#' @importFrom rlang .data
#' @keywords internal
#' @noRd
proxy_2020 <- function(data) {

  cutoff <- lubridate::as_date("2020-01-01")

  # Sub-item 8104002.Curso técnico in the 2012-2019 structure
  tec <- data %>%
    dplyr::filter(.data$code == 107680, .data$date < cutoff) %>%
    dplyr::select("date", tec_pctc = "pctc", tec_weig = "weig")

  if (nrow(tec) == 0) return(data)

  # Weighted mean of the item and the sub-item with the indicated sign
  proxy <- function(item_code, sign) {
    data %>%
      dplyr::filter(.data$code == item_code, .data$date < cutoff) %>%
      dplyr::inner_join(tec, by = "date") %>%
      dplyr::mutate(
        pctc = (.data$weig * .data$pctc + sign * .data$tec_weig * .data$tec_pctc) /
          (.data$weig + sign * .data$tec_weig)
        ) %>%
      dplyr::select("date", "code", "pctc")
  }

  adj <- dplyr::bind_rows(
    proxy(12427, +1),  # 8101.Cursos regulares
    proxy(107678, -1)  # 8104.Cursos diversos
    )

  data %>%
    dplyr::left_join(adj, by = c("date", "code"), suffix = c("", "_proxy")) %>%
    dplyr::mutate(pctc = dplyr::coalesce(.data$pctc_proxy, .data$pctc)) %>%
    dplyr::select(-"pctc_proxy")
}
