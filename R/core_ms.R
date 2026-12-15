#' Computes core inflation using the smoothed trimmed means method (IPCA-MS)
#'
#' Same five steps as [core_ma()] (Section 2.4 of BCB's Technical Note 57), but
#' nine items with infrequent price adjustments have their monthly change replaced
#' by the geometric mean of their last 12 monthly changes before trimming:
#' 2201 Combustíveis (domésticos), 2202 Energia elétrica residencial,
#' 5101 Transporte público, 5104 Combustíveis (veículos), 7101 Serviços pessoais,
#' 7202 Fumo, 8101 Cursos regulares, 8104 Cursos diversos and 9101 Comunicação
#' (see `smoothed` in [ipca_classes_2020]).
#'
#' Months in which any smoothed item lacks a 12-month history are dropped, so the
#' series starts 11 months after the first observation in `data`. Pass data from
#' both SIDRA tables (1419 and 7060) to cover the first months of 2020.
#'
#' @param data Dataframe object with inflation items data.
#' @param change A string with the column name of the percentage change of the inflation items.
#' @param weight A string with the column name of the weight of the inflation items.
#' @param code A string with the column name of the code of the inflation items as provided in [get_ipca()].
#' @param date A string with the name of the date column.
#' @importFrom rlang .data
#' @return Calculated core inflation tibble.
#' @export
#'
#' @examples
#' \dontrun{
#' library(magrittr)
#' library(dplyr)
#'
#' ipca_ms <- get_ipca(period = "all") %>%
#' group_desc() %>%
#' dplyr::filter(group == "Item") %>%
#' core_ms(., "pct_change", "weight", "code", "date")
#' }
core_ms <- function(data, change, weight, code, date){

  df <- data
  pc <- change
  we <- weight
  cd <- code
  dt <- date

  # Check if data is data frame
  if(!is.data.frame(df)) {
    rlang::abort("{data} must be a data frame.")
  }

  # Check if inflation percent change column is present in dataset
  if(!pc %in% colnames(df) | !rlang::is_double(df[[pc]])){
    rlang::abort("The percent {change} column must be numeric and present in the dataset.")
  }

  # Check if inflation weight column is present in dataset
  if(!we %in% colnames(df) | !rlang::is_double(df[[we]])){
    rlang::abort("Column of {weight} must be numeric and present in the dataset.")
  }

  # Check if inflation items code is presente in dataset
  if(!cd %in% colnames(df) | !rlang::is_double(df[[cd]])) {
    rlang::abort("Column of {code} must be numeric and present in the dataset.")
  }

  # Check if items to smooth is presente in dataset
  if(
    !all(
      unique(c(.ipca_classes_2012[["smoothed"]], .ipca_classes_2020[["smoothed"]])) %in%
      df[[cd]]
      )
    ){
    rlang::abort("Items to smooth are not present in the dataset.")
  }

  # Check if date column is present in dataset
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

  # Calculate inflation core
  ipca_core <- ipca_core %>%
    dplyr::group_by(.data$code) %>%
    dplyr::mutate(
      new_pctc = dplyr::if_else(
        .data$code %in% c(.ipca_classes_2012[["smoothed"]], .ipca_classes_2020[["smoothed"]]),
        # Geometric mean of the last 12 monthly changes (NT 57, section 2.4)
        (RcppRoll::roll_prodr((1 + (.data$pctc / 100)), n = 12)^(1 / 12) - 1) * 100,
        .data$pctc
        )
      ) %>%
    dplyr::group_by(.data$date) %>%
    dplyr::filter(!any(is.na(.data$new_pctc))) %>%
    dplyr::ungroup() %>%
    core_ma(., "new_pctc", "weig", "date") %>%
    dplyr::rename("ipca_ms" = 2)

  return(ipca_core)

}
