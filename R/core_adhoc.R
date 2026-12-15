#' Computes core inflation using the exclusion method (IPCA-EX0, EX1, EX2, EX3, EX-FE)
#'
#' Aggregates the IPCA components listed in [ipca_classes_2020] (from January 2020)
#' or [ipca_classes_2012] (before that) with a weighted mean of their price changes,
#' as described in Section 2.1 of BCB's Technical Note 57 (Dec/2025). Besides the
#' exclusion cores, the EX3 Serviços and EX3 Industriais aggregates (formerly
#' "serviços subjacente" and "industriais núcleo") can also be computed.
#'
#' @param core A string specifying the aggregate: "ex0", "ex1", "ex2", "ex3", "exfe",
#'   "ex3_servicos", "ex3_industriais", "monitorados", "servicos", "servicos_subjacente",
#'   "servicos_ex_subjacente", "servicos_ex_passagem" (services ex-airfare),
#'   "servicos_intensivos" (labor-intensive services, BCB RI Dec/2013 and Jun/2024) or
#'   "servicos_intensivos_ex_dom" (labor-intensive ex-domestic workers and labor).
#' @param data Dataframe object with inflation data (all hierarchy levels, as provided by [get_ipca()]).
#' @param change A string with the column name of the percentage change of the inflation components.
#' @param weight A string with the column name of the weight of the inflation components.
#' @param code A string with the column name of the code of the inflation components as provided in [get_ipca()].
#' @param date A string with the name of the date column.
#' @importFrom rlang .data :=
#' @return Calculated core inflation tibble.
#' @export
#'
#' @examples
#' \dontrun{
#' library(magrittr)
#' ipca_ex0 <- get_ipca(period = "all") %>%
#' core_adhoc("ex0", ., "pct_change", "weight", "code", "date")
#' }
core_adhoc <- function(core, data, change, weight, code, date){

  ci <- core
  df <- data
  pc <- change
  we <- weight
  cd <- code
  dt <- date

  valid_cores <- c("ex0", "ex1", "ex2", "ex3", "exfe", "ex3_servicos", "ex3_industriais",
                   "monitorados", "servicos", "servicos_subjacente", "servicos_ex_subjacente",
                   "servicos_ex_passagem", "servicos_intensivos", "servicos_intensivos_ex_dom")

  # Check valid inflation cores
  if(rlang::is_null(ci) || length(ci) != 1 || !ci %in% valid_cores) {
    rlang::abort(
      paste0("Pass a valid inflation {core}: ", paste(valid_cores, collapse = ", "), ".")
      )
  }

  # Check if data is data frame
  if(!is.data.frame(df)) {
    rlang::abort("Data must be a data frame,")
  }

  # Check if inflation percent change column is present in data
  if(!pc %in% colnames(df) | !rlang::is_double(df[[pc]])){
    rlang::abort("The percent {change} column must be numeric and present in the dataset.")
  }

  # Check if inflation weight column is present in data
  if(!we %in% colnames(df) | !rlang::is_double(df[[we]])){
    rlang::abort("Column of {weight} must be numeric and present in the dataset.")
  }

  # Check if inflation sub-items code is presente in data
  if(!cd %in% colnames(df) | !rlang::is_double(df[[cd]])) {
    rlang::abort("Column of {code} must be numeric and present in the dataset.")
  }

  # Check if date column is present in data
  if(!dt %in% colnames(df) | !lubridate::is.Date(df[[dt]])){
    rlang::abort("Column of {date} must be of class Date and be present in the dataset.")
  }

  # Inflation core data
  ipca_core <- dplyr::tibble(
    "date" = df[[dt]],
    "pctc" = df[[pc]],
    "weig" = df[[we]],
    "code" = df[[cd]]
    )

  # Filter the components of the aggregate according to the IPCA structure in force
  ipca_core <- ipca_core %>%
    dplyr::filter(
      dplyr::case_when(
        date >= lubridate::as_date("2020-01-01") ~ code %in% .ipca_classes_2020[[ci]],
        TRUE ~ code %in% .ipca_classes_2012[[ci]]
        )
      )
  ci <- paste0("ipca_", ci)

  # Calculate inflation core
  ipca_core <- ipca_core %>%
    dplyr::group_by(date) %>%
    dplyr::summarise(
      {{ci}} := stats::weighted.mean(.data$pctc, .data$weig, na.rm = TRUE) %>% round(2),
      .groups = "drop"
      )

  return(ipca_core)

}
