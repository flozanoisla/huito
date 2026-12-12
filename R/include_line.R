#' Line layer
#'
#' Insert a straight line in the label, e.g. to separate sections.
#'
#' @param label label output
#' @param from start coordinate (numeric vector: x, y)
#' @param to end coordinate (numeric vector: x, y)
#' @param color line color (string: "black")
#' @param linewidth line width (numeric: 0.5)
#' @param linetype line type: "solid", "dashed", "dotted", ... (string: "solid")
#'
#' @return list with the label options and data
#'
#' @export
#'
#' @examples
#'
#' library(huito)
#'
#' label <- label_layout(size = c(10, 2.5)
#'                       , border_color = "black"
#'                       ) %>%
#'   include_line(from = c(3, 0.3), to = c(3, 2.2), linetype = "dashed") %>%
#'   include_text(value = "huito", position = c(6.5, 1.25), size = 20)
#'
#' label %>% label_print(mode = "sample")
#'

include_line <- function(label
                         , from
                         , to
                         , color = "black"
                         , linewidth = 0.5
                         , linetype = "solid"
                         ) {

  from <- parse_xy(from, "from")
  to <- parse_xy(to, "to")

  color <- if(is_blank(color)) "black" else color
  linewidth <- if(is_blank(linewidth)) 0.5 else as.numeric(linewidth)
  linetype <- if(is_blank(linetype)) "solid" else linetype

  opt <- list(value = "huito-line"
              , position = from %>% paste0(collapse = "*")
              , to = to %>% paste0(collapse = "*")
              , color = color
              , linewidth = linewidth
              , linetype = linetype
              )

  add_layer(label, opt, element = "line")

}

#' Box layer
#'
#' Insert a rectangle (optionally with rounded corners) in the label, e.g. as
#' a frame or a colored background for a section.
#'
#' @param label label output
#' @param position center coordinate (numeric vector: x, y)
#' @param size box size (numeric vector: width, height)
#' @param border_color border color (string: "black")
#' @param border_width border width (numeric: 0.5)
#' @param background fill color (string: NA, transparent)
#' @param radius corner radius, from 0 (square) to 0.5 (numeric: 0)
#' @param linetype border line type (string: "solid")
#'
#' @return list with the label options and data
#'
#' @export
#'
#' @examples
#'
#' library(huito)
#'
#' label <- label_layout(size = c(10, 2.5)) %>%
#'   include_box(position = c(5, 1.25)
#'               , size = c(9.6, 2.1)
#'               , radius = 0.15
#'               , background = "#FFF3C4"
#'               ) %>%
#'   include_text(value = "huito", position = c(5, 1.25), size = 20)
#'
#' label %>% label_print(mode = "sample")
#'

include_box <- function(label
                        , position
                        , size
                        , border_color = "black"
                        , border_width = 0.5
                        , background = NA
                        , radius = 0
                        , linetype = "solid"
                        ) {

  position <- parse_xy(position, "position")
  size <- parse_xy(size, "size")

  border_color <- if(is_blank(border_color)) "transparent" else border_color
  border_width <- if(is_blank(border_width)) 0 else as.numeric(border_width)
  background <- if(is_blank(background)) "transparent" else background
  radius <- if(is_blank(radius)) 0 else min(max(as.numeric(radius), 0), 0.5)
  linetype <- if(is_blank(linetype)) "solid" else linetype

  opt <- list(value = "huito-box"
              , position = position %>% paste0(collapse = "*")
              , size = size %>% paste0(collapse = "*")
              , color = background
              , border_color = border_color
              , linewidth = border_width
              , radius = radius
              , linetype = linetype
              )

  add_layer(label, opt, element = "box")

}

# helpers ------------------------------------------------------------------

is_blank <- function(x) {
  any(is.null(x)) || length(x) == 0 || any(is.na(x)) || any(x == "")
}

parse_xy <- function(x, arg) {

  if (is_blank(x)) stop("Add the '", arg, "' coordinates: c(x, y)", call. = FALSE)

  x <- if (is.character(x)) {
    x %>% gsub("[[:space:]]", "", .) %>% strsplit("[*]") %>% unlist() %>% as.numeric()
  } else {
    as.numeric(x)
  }

  if (length(x) != 2 || any(is.na(x))) {
    stop("'", arg, "' must have two numbers: c(x, y)", call. = FALSE)
  }

  x

}

# Append one static layer to the label options
add_layer <- function(label, opt, element) {

  opt <- opt %>%
    tibble::enframe(name = "option") %>%
    dplyr::mutate(element = element) %>%
    dplyr::mutate(type = "static") %>%
    dplyr::select("element", "type", dplyr::everything()) %>%
    dplyr::bind_rows(label$opts, .) %>%
    dplyr::mutate(nlayer = dplyr::case_when(
      is.na(.data$nlayer) ~ length(unique(.data$nlayer)) - 1
      , TRUE ~ .data$nlayer
    ))

  list(opts = opt
       , data = label$data)

}
