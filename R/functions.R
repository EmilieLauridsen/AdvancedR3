#' Table function
#' @param data cv_risk
#' @returns table
create_table_descriptive_stats <- function(data) {
  data |>
    select(where(is.numeric)) |>
    tidyr::pivot_longer(everything()) |>
    dplyr::group_by(name) |>
    dplyr::summarise(across(value, list(mean = mean, sd = sd)))
}
