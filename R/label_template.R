#' Label sheet templates
#'
#' Layout of commercial label sheets (adhesive labels), to print each label at
#' its exact place with `label_print(template = ...)`. Call it without
#' arguments to list the available templates, with a name to get one, or with
#' the measures of your own sheet to build a custom template. All measures are
#' in centimeters.
#'
#' @param name template name, see `label_template()` (string: NULL)
#' @param size label size (numeric vector: width, height)
#' @param ncol labels per row (numeric)
#' @param nrow labels per column (numeric)
#' @param paper sheet size (numeric vector: width, height; default A4)
#' @param top distance from the top of the sheet to the first row (numeric)
#' @param left distance from the left of the sheet to the first column
#'   (numeric)
#' @param hgap horizontal space between labels (numeric: 0)
#' @param vgap vertical space between labels (numeric: 0)
#'
#' @details Measures come from the manufacturer's specifications. Print a
#'   first page on plain paper and check it against a sheet before using the
#'   labels: printers can shift the page a few millimeters.
#'
#' @return A `huito_template` list, or a data frame with the templates when
#'   called without arguments
#'
#' @export
#'
#' @examples
#'
#' library(huito)
#'
#' label_template()
#'
#' label_template("L7160")
#'
#' # custom sheet: 4 x 10 labels of 4.5 x 2.5 cm on A4
#' label_template(size = c(4.5, 2.5), ncol = 4, nrow = 10
#'                , top = 2.35, left = 1.25, hgap = 0.25)
#'

label_template <- function(name = NULL
                           , size = NULL
                           , ncol = NULL
                           , nrow = NULL
                           , paper = c(21.0, 29.7)
                           , top = NULL
                           , left = NULL
                           , hgap = 0
                           , vgap = 0
                           ) {

  templates <- huito_templates()

  if (is.null(name) && is.null(size)) {
    return(templates)
  }

  if (!is.null(name)) {

    key <- toupper(gsub("[[:space:]]", "", name))
    row <- templates[toupper(templates$name) == key, ]

    if (nrow(row) == 0) {
      stop("Unknown template '", name, "'. Available: "
           , paste(templates$name, collapse = ", "), call. = FALSE)
    }

    tpl <- list(name = row$name
                , size = c(row$width, row$height)
                , ncol = row$ncol
                , nrow = row$nrow
                , paper = c(row$paper_width, row$paper_height)
                , top = row$top
                , left = row$left
                , hgap = row$hgap
                , vgap = row$vgap)

  } else {

    if (is.null(ncol) || is.null(nrow)) {
      stop("A custom template needs size, ncol and nrow", call. = FALSE)
    }

    tpl <- list(name = "custom"
                , size = as.numeric(size)
                , ncol = as.integer(ncol)
                , nrow = as.integer(nrow)
                , paper = as.numeric(paper)
                , top = NULL
                , left = NULL
                , hgap = as.numeric(hgap)
                , vgap = as.numeric(vgap))

    # center the grid on the sheet when no offsets are given
    used_w <- tpl$ncol * tpl$size[1] + (tpl$ncol - 1) * tpl$hgap
    used_h <- tpl$nrow * tpl$size[2] + (tpl$nrow - 1) * tpl$vgap

    tpl$left <- if (is.null(left)) (tpl$paper[1] - used_w) / 2 else as.numeric(left)
    tpl$top <- if (is.null(top)) (tpl$paper[2] - used_h) / 2 else as.numeric(top)

  }

  used_w <- tpl$left + tpl$ncol * tpl$size[1] + (tpl$ncol - 1) * tpl$hgap
  used_h <- tpl$top + tpl$nrow * tpl$size[2] + (tpl$nrow - 1) * tpl$vgap

  if (used_w > tpl$paper[1] + 1e-6 || used_h > tpl$paper[2] + 1e-6) {
    stop("The labels do not fit on the sheet", call. = FALSE)
  }

  structure(tpl, class = c("huito_template", "list"))

}

#' @export
print.huito_template <- function(x, ...) {

  cat("<huito template:", x$name, ">\n")
  cat("  label :", paste(round(x$size, 2), collapse = " x "), "cm\n")
  cat("  grid  :", x$ncol, "x", x$nrow, "=", x$ncol * x$nrow, "labels per sheet\n")
  cat("  paper :", paste(round(x$paper, 2), collapse = " x "), "cm\n")
  cat("  top/left :", round(x$top, 3), "/", round(x$left, 3), "cm\n")
  cat("  gaps (h/v):", round(x$hgap, 3), "/", round(x$vgap, 3), "cm\n")
  invisible(x)

}

# Built-in templates (cm) ---------------------------------------------------

huito_templates <- function() {

  inch <- 2.54

  data.frame(
    name = c("L7160", "L7163", "L7651", "L7173", "5160", "5163", "5167")
    , description = c(
      "Avery A4, 21 labels 63.5 x 38.1 mm"
      , "Avery A4, 14 labels 99.1 x 38.1 mm"
      , "Avery A4, 65 labels 38.1 x 21.2 mm"
      , "Avery A4, 10 labels 99.1 x 57 mm"
      , "Avery Letter, 30 labels 1 x 2-5/8 in"
      , "Avery Letter, 10 labels 2 x 4 in"
      , "Avery Letter, 80 labels 1/2 x 1-3/4 in"
    )
    , width = c(6.35, 9.91, 3.81, 9.91, 2.625 * inch, 4 * inch, 1.75 * inch)
    , height = c(3.81, 3.81, 2.12, 5.70, 1 * inch, 2 * inch, 0.5 * inch)
    , ncol = c(3, 2, 5, 2, 3, 2, 4)
    , nrow = c(7, 7, 13, 5, 10, 5, 20)
    , paper_width = c(21.0, 21.0, 21.0, 21.0, 8.5 * inch, 8.5 * inch, 8.5 * inch)
    , paper_height = c(29.7, 29.7, 29.7, 29.7, 11 * inch, 11 * inch, 11 * inch)
    , top = c(1.515, 1.515, 1.07, 0.60, 0.5 * inch, 0.5 * inch, 0.5 * inch)
    , left = c(0.725, 0.465, 0.467, 0.465, 0.1875 * inch, 0.15625 * inch, 0.3 * inch)
    , hgap = c(0.25, 0.25, 0.254, 0.25, 0.125 * inch, 0.1875 * inch, 0.3 * inch)
    , vgap = c(0, 0, 0, 0, 0, 0, 0)
  )

}

# Template measures in the label units
template_in_units <- function(tpl, units) {

  units <- if (is.null(units) || length(units) == 0) "cm" else as.character(units)

  k <- switch(units
              , cm = 1
              , mm = 10
              , `in` = 1 / 2.54
              , stop("Templates support labels in cm, mm or in", call. = FALSE))

  for (m in c("size", "paper", "top", "left", "hgap", "vgap")) tpl[[m]] <- tpl[[m]] * k

  tpl

}

# One sheet with the labels at their template positions
template_page <- function(plots, tpl) {

  page <- cowplot::ggdraw(xlim = c(0, tpl$paper[1]), ylim = c(0, tpl$paper[2])) +
    theme(plot.margin = grid::unit(c(0, 0, 0, 0), "pt"))

  for (i in seq_along(plots)) {

    col <- (i - 1) %% tpl$ncol
    row <- (i - 1) %/% tpl$ncol

    x <- tpl$left + col * (tpl$size[1] + tpl$hgap)
    y <- tpl$paper[2] - tpl$top - (row + 1) * tpl$size[2] - row * tpl$vgap

    page <- page +
      cowplot::draw_plot(plots[[i]]
                         , x = x, y = y
                         , width = tpl$size[1], height = tpl$size[2])

  }

  page

}
