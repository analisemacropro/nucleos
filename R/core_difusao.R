#' Computes the IPCA diffusion index
#'
#' Share (\%) of IPCA sub-items with positive monthly price change, as described in
#' Section 2.6 of BCB's Technical Note 57 (Dec/2025). Weights are not used and only
#' sub-items actually surveyed in the month (non-missing change) are counted.
#'
#' @param data Dataframe object with inflation sub-items data.
#' @param change A string with the column name of the percentage change of the inflation sub-items.
#' @param date A string with the name of the date column.
#' @importFrom rlang .data
#' @return Diffusion index tibble.
#' @export
#'
#' @examples
#' \dontrun{
#' library(magrittr)
#' library(dplyr)
#'
#' ipca_difusao <- get_ipca(period = "all") %>%
#' group_desc() %>%
#' dplyr::filter(group == "Subitem") %>%
#' core_difusao(., "pct_change", "date")
#' }
core_difusao <- function(data, change, date){

  df <- data
  pc <- change
  dt <- date

  # Check if data is data frame
  if(!is.data.frame(df)) {
    rlang::abort("{data} must be a data frame.")
  }

  # Check if inflation percent change column is present in data
  if(!pc %in% colnames(df) | !rlang::is_double(df[[pc]])){
    rlang::abort("The percent {change} column must be numeric and present in the dataset.")
  }

  # Check if date column is present in data
  if(!dt %in% colnames(df) | !lubridate::is.Date(df[[dt]])){
    rlang::abort("Column of {date} must be of class Date and be present in the dataset.")
  }

  # Diffusion data
  ipca_dif <- dplyr::tibble(
    "date" = df[[dt]],
    "pctc" = df[[pc]]
  ) %>%
    dplyr::filter(!is.na(.data$pctc))

  # Calculate diffusion index
  ipca_dif <- ipca_dif %>%
    dplyr::group_by(.data$date) %>%
    dplyr::summarise(
      ipca_difusao = (100 * mean(.data$pctc > 0)) %>% round(2),
      .groups = "drop"
      )

  return(ipca_dif)
}
