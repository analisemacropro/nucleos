#' Identify the hierarchy level of each IPCA component
#'
#' Adds two columns to the output of [get_ipca()]: `snipc`, the SNIPC code that
#' prefixes each description (1 digit for groups, 2 for subgroups, 4 for items and
#' 7 for sub-items), and `group`, the hierarchy level as a label ("Geral", "Grupo",
#' "Subgrupo", "Item" or "Subitem"). The `group` column is what the core functions
#' use to pick items ([core_ma()], [core_ms()]) or sub-items ([core_p55()],
#' [core_difusao()]).
#'
#' @param data Output from [get_ipca()] (a tibble, or the list returned with
#'   `unite = FALSE`).
#' @return Tibble (or list of tibbles) with the new columns `snipc` and `group`.
#' @export
#'
#' @examples
#' \dontrun{
#' library(magrittr)
#' my_df <- get_ipca(table = 7060, period = "last") %>%
#' group_desc()
#' }
group_desc <- function(data) {

  if(rlang::is_bare_list(data)) {
    df_desc <- data %>%
      purrr::map(
        ~dplyr::mutate(
          .x,
          snipc = stringr::str_count(desc, "\\d"),
          group = dplyr::case_when(
            snipc == 0 ~ "Geral",
            snipc == 1 ~ "Grupo",
            snipc == 2 ~ "Subgrupo",
            snipc == 4 ~ "Item",
            snipc == 7 ~ "Subitem"
          ),
          snipc = stringr::str_sub(desc, 1, stringr::str_count(desc, "\\d"))
        )
      )
  } else df_desc <- data %>%
      dplyr::mutate(
        snipc = stringr::str_count(.data$desc, "\\d"),
        group = dplyr::case_when(
          snipc == 0 ~ "Geral",
          snipc == 1 ~ "Grupo",
          snipc == 2 ~ "Subgrupo",
          snipc == 4 ~ "Item",
          snipc == 7 ~ "Subitem"
        ),
        snipc = stringr::str_sub(.data$desc, 1, stringr::str_count(.data$desc, "\\d"))
      )

  return(df_desc)

}
