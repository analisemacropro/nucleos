#' Computes core inflation using the weighted percentile method (IPCA-P55)
#'
#' The P55 core is the price change of the sub-item at the 55th percentile of the
#' weighted cross-section distribution of sub-item price changes, as described in
#' Section 2.5 of BCB's Technical Note 57 (Dec/2025). The 55th percentile (instead of
#' the median) minimises the bias relative to headline inflation.
#'
#' @param data Dataframe object with inflation sub-items data.
#' @param change A string with the column name of the percentage change of the inflation sub-items.
#' @param weight A string with the column name of the weight of the inflation sub-items.
#' @param date A string with the name of the date column.
#' @param percentile Percentile of the weighted distribution (BCB uses 55).
#' @importFrom rlang .data
#' @return Calculated core inflation tibble.
#' @export
#'
#' @examples
#' \dontrun{
#' library(magrittr)
#' library(dplyr)
#'
#' ipca_p55 <- get_ipca(period = "all") %>%
#' group_desc() %>%
#' dplyr::filter(group == "Subitem") %>%
#' core_p55(., "pct_change", "weight", "date")
#' }
core_p55 <- function(data, change, weight, date, percentile = 55){

  df <- data
  pc <- change
  we <- weight
  dt <- date

  # Check if data is data frame
  if(!is.data.frame(df)) {
    rlang::abort("{data} must be a data frame.")
  }

  # Check if inflation percent change column is present in data
  if(!pc %in% colnames(df) | !rlang::is_double(df[[pc]])){
    rlang::abort("The percent {change} column must be numeric and present in the dataset.")
  }

  # Check if inflation weight column is present in data
  if(!we %in% colnames(df) | !rlang::is_double(df[[we]])){
    rlang::abort("Column of {weight} must be numeric and present in the dataset.")
  }

  # Check if date column is present in data
  if(!dt %in% colnames(df) | !lubridate::is.Date(df[[dt]])){
    rlang::abort("Column of {date} must be of class Date and be present in the dataset.")
  }

  # Check percentile
  if(!rlang::is_double(percentile) | percentile <= 0 | percentile >= 100) {
    rlang::abort("{percentile} must be a number between 0 and 100.")
  }

  # Inflation core data
  ipca_core <- dplyr::tibble(
    "date" = df[[dt]],
    "pctc" = df[[pc]],
    "weig" = df[[we]]
  ) %>%
    dplyr::filter(!is.na(.data$pctc), !is.na(.data$weig))

  # Calculate inflation core
  ipca_core <- ipca_core %>%
    dplyr::group_by(.data$date) %>%
    dplyr::arrange(.data$pctc, .by_group = TRUE) %>%
    # Cumulative weight as share (%) of the month total
    dplyr::mutate(csum = 100 * cumsum(.data$weig) / sum(.data$weig)) %>%
    # First sub-item whose cumulative weight reaches the percentile
    dplyr::filter(.data$csum >= percentile) %>%
    dplyr::summarise(
      ipca_p55 = dplyr::first(.data$pctc) %>% round(2),
      .groups = "drop"
      )

  return(ipca_core)
}
