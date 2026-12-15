#' Computes core inflation using the non-smoothed trimmed means method (IPCA-MA)
#'
#' Follows the five steps of Section 2.3 of BCB's Technical Note 57 (Dec/2025):
#' items are sorted by price change, 20\% of the cumulative weight is trimmed from
#' each tail, boundary items are kept with their partial weight, and the core is the
#' weighted mean of the remaining items with normalised weights.
#'
#' @param data Dataframe object with inflation items data.
#' @param change A string with the column name of the percentage change of the inflation items.
#' @param weight A string with the column name of the weight of the inflation items.
#' @param date A string with the name of the date column.
#' @param trim Share of the cumulative weight trimmed from each tail (BCB uses 0.2).
#' @importFrom rlang .data
#' @return Calculated core inflation tibble.
#' @export
#'
#' @examples
#' \dontrun{
#' library(magrittr)
#' library(dplyr)
#'
#' ipca_ma <- get_ipca(period = "all") %>%
#' group_desc() %>%
#' dplyr::filter(group == "Item") %>%
#' core_ma(., "pct_change", "weight", "date")
#' }
core_ma <- function(data, change, weight, date, trim = 0.2){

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

  # Check trim share
  if(!rlang::is_double(trim) | trim <= 0 | trim >= 0.5) {
    rlang::abort("{trim} must be a number between 0 and 0.5.")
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
    dplyr::mutate(
      # Cumulative weight (upper and lower bound of each item) as share of the month total
      total    = sum(.data$weig),
      csum     = cumsum(.data$weig),
      csum_lag = .data$csum - .data$weig,
      lower    = trim * .data$total,
      upper    = (1 - trim) * .data$total
      ) %>%
    # Exclude items entirely below the lower cut or entirely above the upper cut
    dplyr::filter(.data$csum > .data$lower, .data$csum_lag < .data$upper) %>%
    # Boundary items keep only the part of their weight inside the cut
    dplyr::mutate(
      new_weig = pmin(.data$csum, .data$upper) - pmax(.data$csum_lag, .data$lower)
      ) %>%
    dplyr::summarise(
      ipca_ma = stats::weighted.mean(.data$pctc, .data$new_weig) %>% round(2),
      .groups = "drop"
      )

  return(ipca_core)
}
