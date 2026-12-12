#' Shape circle
#'
#' Circle geom shape for ggplot2. Works like [shape_hexagon()]: the area
#' outside the circle (panel) can be filled with a color, which becomes
#' transparent when the sticker is exported as PNG.
#'
#' @param size circle radius (numeric: 5.08)
#' @param border_width line width (numeric: NA)
#' @param background fill color inside the circle (string: "transparent")
#' @param border_color border color (string: "black")
#' @param units units for shape (string: "cm")
#' @param panel_color color outside the circle (string: "green")
#' @param panel_size half side of the square panel (numeric: NA, a bit
#'   bigger than the circle)
#'
#' @return ggplot
#'
#' @export
#'
#' @examples
#'
#' library(huito)
#'
#' shape_circle(border_width = 1
#'              , background = "red"
#'              )
#'

shape_circle <- function(size = 5.08
                         , border_width = NA
                         , background = NA
                         , border_color = "black"
                         , units = "cm"
                         , panel_color = "green"
                         , panel_size = NA
                         ) {

  size <- if(is_blank(size)) {
    stop("include circle size")
  } else if(is.character(size)) {
    size %>%
      gsub("[[:space:]]", "", .) %>%
      strsplit(., "[*]") %>%
      unlist() %>% as.numeric()
  } else { size }

  panel_size <- if(is_blank(panel_size)) {
    size * shape_panel_ratio("circle")
  } else { as.numeric(panel_size) }

  background <- if(is_blank(background)) "transparent" else background
  panel_color <- if(is_blank(panel_color)) "transparent" else panel_color
  border_width <- if(is_blank(border_width)) 0 else as.numeric(border_width)
  border_color <- if(is_blank(border_color)) "transparent" else border_color

  # circle ------------------------------------------------------------------

  angle <- seq(0, 2 * pi, length.out = 361)

  circle <- data.frame(x = size * cos(angle)
                       , y = size * sin(angle))

  # panel: square with a circular hole --------------------------------------
  # one closed path: the square counterclockwise, then the circle clockwise,
  # so the circle is left empty (as in shape_hexagon())

  sq <- panel_size

  panel <- rbind(
    data.frame(x = c(sq, sq, -sq, -sq, sq)
               , y = c(-sq, sq, sq, -sq, -sq))
    , data.frame(x = rev(circle$x), y = rev(circle$y))
  )

  ggplot2::ggplot() +
    scale_x_continuous(expand = c(0, border_width/10)) +
    scale_y_continuous(expand = c(0, border_width/10)) +
    coord_fixed() +
    ggplot2::theme(panel.background = element_rect(colour = panel_color, linewidth = border_width*2, fill = NA)
                   , line = element_blank()
                   , rect = element_blank()
                   , axis.text = element_blank()
                   , axis.title = element_blank()
                   , axis.ticks.length = unit(0, "pt")
                   , legend.box = NULL
                   , plot.margin = unit(rep(0, 4), units)
                   , panel.border = element_blank()
                   ) +
    ggplot2::geom_polygon(aes(x = .data$x, y = .data$y)
                          , data = panel
                          , fill = panel_color
                          ) +
    ggplot2::geom_polygon(aes(x = .data$x, y = .data$y)
                          , data = circle
                          , linewidth = border_width
                          , color = border_color
                          , fill = background
                          )

}

# Panel half side / shape size, so the panel just wraps the shape
shape_panel_ratio <- function(shape) {

  switch(shape
         , hexagon = 1.157175
         , circle = 1.002
         , 1.157175)

}
