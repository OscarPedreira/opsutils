#' Apply a Standard Report Theme
#'
#' Sets the base theme, colours, and high-level labels for a standard plot.
#'
#' @param title The main title for the chart.
#' @return A list of ggplot2 objects.
#' @export
economist_theme_config <- function(title) {
  list(
    ggthemes::theme_economist(),
    ggthemes::scale_fill_economist(),
    ggthemes::scale_colour_economist(),
    ggplot2::theme(legend.justification = "left"),
    ggplot2::labs(
      title = title,
      x = NULL,
      y = NULL,
      fill = NULL,
      colour = NULL
    )
  )
}

#' Format Y-Axis as Currency
#'
#' Applies a continuous scale to the y-axis formatted as currency,
#' with the axis positioned on the right.
#'
#' @param prefix The currency symbol to use. Defaults to "£".
#' @param ... Other arguments passed to ggplot2::scale_y_continuous().
#' @return A ggplot2 scale object.
#' @export
scale_y_currency <- function(prefix = "£", ...) {
  ggplot2::scale_y_continuous(
    position = "right",
    labels = scales::label_currency(prefix = prefix),
    ...
  )
}

#' Format Y-Axis as Percent
#'
#' Applies a continuous scale to the y-axis formatted as percentages,
#' with the axis positioned on the right.
#'
#' @param ... Other arguments passed to ggplot2::scale_y_continuous().
#' @return A ggplot2 scale object.
#' @export
scale_y_percent <- function(...) {
  ggplot2::scale_y_continuous(
    position = "right",
    labels = scales::label_percent(),
    ...
  )
}
