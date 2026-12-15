#' Computes core inflation using the double weight method (IPCA-DP)
#'
#' Weighted mean of item price changes with weights that penalise volatility
#' (Section 2.2 of BCB's Technical Note 57). For each month, the volatility of an
#' item is the standard deviation of the difference between its monthly change and
#' headline IPCA over the 48 months ending in that month; the adjusted weight is the
#' original weight divided by that volatility, renormalised to sum to one.
#'
#' The 48-month window crosses the January 2020 change in the IPCA structure. For
#' the items 8101 (Cursos regulares) and 8104 (Cursos diversos), whose composition
#' changed, the pre-2020 history is replaced by the proxies of Table 4 of the note
#' (sub-item "Curso técnico" moved from 8104 to 8101). The proxies are used only in
#' windows ending after the change and require the full dataset (all hierarchy
#' levels), as returned by [get_ipca()] with both SIDRA tables.
#'
#' The series starts 48 months after the first observation in `data`.
#'
#' @param data Dataframe object with inflation index and items data.
#' @param change A string with the column name of the percentage change of the inflation index and items.
#' @param weight A string with the column name of the weight of the inflation index and items.
#' @param code A string with the column name of the code of the inflation index and items as provided in [get_ipca()].
#' @param group A string with the column name of the group of the inflation index and items as provided in [group_desc()].
#' @param date A string with the name of the date column.
#' @importFrom rlang .data
#' @return Calculated core inflation tibble.
#' @export
#'
#' @examples
#' \dontrun{
#' library(magrittr)
#'
#' ipca_dp <- get_ipca(period = "all") %>%
#' group_desc() %>%
#' core_dp(., "pct_change", "weight", "code", "group", "date")
#' }
core_dp <- function(data, change, weight, code, group, date){

  df <- data
  pc <- change
  we <- weight
  cd <- code
  gp <- group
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

  # Check if inflation items group description is presente in dataset
  if(!gp %in% colnames(df) | !rlang::is_character(df[[gp]])) {
    rlang::abort("Column of {group} must be character and present in the dataset.")
  }

  # Check if date column is present in dataset
  if(!dt %in% colnames(df) | !lubridate::is.Date(df[[dt]])){
    rlang::abort("Column of {date} must be of class Date and be present in the dataset.")
  }

  # Inflation core data
  ipca_core <- dplyr::tibble(
    "date" = df[[dt]],
    "pctch" = df[[pc]],
    "weigh" = df[[we]],
    "code"  = df[[cd]],
    "group" = df[[gp]]
  )

  # Monthly percentage change in the inflation index (IPCA)
  idx_change <- ipca_core %>%
    dplyr::filter(group == "Geral") %>%
    dplyr::select(date, "ipca" = .data$pctch)

  idx_change <-  stats::ts(
    data = idx_change$ipca,
    start = c(
      lubridate::year(dplyr::first(idx_change$date)),
      lubridate::month(dplyr::first(idx_change$date))
      ),
    frequency = 12
    )

  # Helper: wide monthly time series (dates x items) from a long tibble
  to_wide_ts <- function(df, value) {
    df %>%
      tidyr::pivot_wider(
        id_cols     = date,
        names_from  = code,
        values_from = dplyr::all_of(value)
        ) %>%
      timetk::tk_ts(
        select = -date,
        start = c(
          lubridate::year(dplyr::first(ipca_core$date)),
          lubridate::month(dplyr::first(ipca_core$date))
          ),
        frequency = 12
      )
  }

  # Monthly percentage change in inflation index items (as published)
  items_change <- ipca_core %>%
    dplyr::filter(group == "Item") %>%
    to_wide_ts("pctch")

  # Same series with the Jan/2020 structure-change proxies (NT 57, Table 4),
  # used only to measure volatility in the months after the change
  items_change_proxy <- ipca_core %>%
    dplyr::select("date", pctc = "pctch", weig = "weigh", "code", "group") %>%
    proxy_2020() %>%
    dplyr::filter(group == "Item") %>%
    to_wide_ts("pctc")

  # Monthly weight of inflation index items
  items_weight <- ipca_core %>%
    dplyr::filter(group == "Item") %>%
    to_wide_ts("weigh")

  # Series of differences between item variation and index (IPCA) variation,
  # with and without the structure-change proxies
  items_diff <- items_change - idx_change
  colnames(items_diff) <- colnames(items_change)
  items_diff_proxy <- items_change_proxy - idx_change
  colnames(items_diff_proxy) <- colnames(items_change_proxy)
  proxy_start <- lubridate::as_date("2020-01-01")

  # Create a sequence of all the dates=
  dates_df <- unique(ipca_core$date)

  # Create an empty matrix of dim = dim(items_change)
  dp_weight <- items_change * 0

  roll <- 48

  # Loop over the 48 months before each month (window ends in t-1): standard deviation
  for(i in (roll + 1):nrow(items_diff)){

    # Get rolling's starting year and month
    start_year <- lubridate::year(dates_df[i - roll])
    start_mth <- lubridate::month(dates_df[i - roll])

    # Get rolling's ending year and month
    end_year <- lubridate::year(dates_df[i - 1])
    end_mth <- lubridate::month(dates_df[i - 1])

    # Get rolling data: proxies apply only to windows ending after the structure change
    items_diff_roll <- stats::window(
      if (dates_df[i] >= proxy_start) items_diff_proxy else items_diff,
      start     = c(start_year, start_mth),
      end       = c(end_year, end_mth),
      frequency = 12
      )

    # Calculate standard deviations of the differences
    std_dev <- apply(items_diff_roll, MARGIN = 2, FUN = stats::sd, na.rm = T)

    # Calculate new weights
    dp_weight[i,] <- ((1 / std_dev) / sum(1 / std_dev, na.rm = T)) * items_weight[i,]

  }

  # Rebalance weights
  dp_weight <- dp_weight / rowSums(dp_weight, na.rm = T)

  # Remove first rolling rows from items_change
  items_change <- stats::window(
    items_change,
    start = c(
      lubridate::year(dates_df[roll + 1]),
      lubridate::month(dates_df[roll + 1])
    ),
    frequency = 12
    )

  # Calculate inflation core
  core <- stats::ts(
    rowSums(dp_weight * items_change, na.rm = T),
    start = stats::start(items_change),
    frequency = 12
    )

  ipca_core_dp <- dplyr::tibble(
    date = dates_df[dates_df >= dates_df[roll + 1]],
    ipca_dp = as.vector(core) %>% round(2)
  )

  return(ipca_core_dp)

}
