# Layers are built by calling the functions with the values. Values from the
# fieldbook or from a design file are data: they are never evaluated as R code.

# One row of the label table as a ggplot layer
label_layer <- function(row, label_size, margin, units) {

  num <- function(name) layer_number(row[[name]], name)
  chr <- function(name) as.character(row[[name]])

  switch(
    row$class

    , label = if (row$nlayer %in% "0") {

      cowplot::ggdraw(xlim = c(0, num("W"))
                      , ylim = c(0, num("H"))
                      , clip = "on")

    } else {

      border_width <- num("border_width")

      ggplot2::theme(
        panel.background = ggplot2::element_rect(fill = chr("color"), colour = NA)
        , panel.border = if (border_width %in% 0) {
          ggplot2::element_blank()
        } else {
          ggplot2::element_rect(fill = NA
                                , colour = chr("border_color")
                                , linewidth = border_width)
        }
        , plot.margin = grid::unit(margin, chr("units"))
        , complete = TRUE
      )

    }

    , text = {

      text <- paste0(chr("prefix"), chr("value"))
      size <- num("size")

      if (!is.na(row$max_width)) {
        size <- text_fit(text
                         , size = size
                         , max_width = row$max_width
                         , font = chr("font")
                         , fontface = chr("fontface")
                         , units = units)
      }

      args <- list(label = text
                   , x = num("X")
                   , y = num("Y")
                   , size = size
                   , angle = num("angle")
                   , fontfamily = chr("font")
                   , fontface = chr("fontface")
                   , color = chr("color"))

      do.call(cowplot::draw_label
              , utils::modifyList(args, text_options(row$opts)))

    }

    , barcode = {

      barcode <- switch(chr("code")
                        , qr = barcode_qr
                        , code128 = barcode_code128
                        , stop("Unknown barcode: ", chr("code"), call. = FALSE))

      cowplot::draw_plot(barcode(chr("value"), color = chr("color"))
                         , x = num("X"), y = num("Y")
                         , width = num("W"), height = num("H")
                         , halign = 0.5, valign = 0.5
                         , hjust = 0.5, vjust = 0.5)

    }

    , image = cowplot::draw_plot(
      grid::rasterGrob(image_import(chr("value"), row$opts)
                       , width = grid::unit(1, "npc")
                       , height = grid::unit(1, "npc"))
      , x = num("X"), y = num("Y")
      , width = num("W"), height = num("H")
      , halign = 0.5, valign = 0.5
      , hjust = 0.5, vjust = 0.5)

    , line = cowplot::draw_grob(
      grid::segmentsGrob(x0 = num("X") / label_size[1]
                         , y0 = num("Y") / label_size[2]
                         , x1 = num("X2") / label_size[1]
                         , y1 = num("Y2") / label_size[2]
                         , gp = grid::gpar(col = chr("color")
                                           , lwd = num("linewidth") * ggplot2::.pt
                                           , lty = chr("linetype")
                                           , lineend = "butt"))
      , x = 0, y = 0
      , width = label_size[1], height = label_size[2])

    , box = cowplot::draw_grob(
      grid::roundrectGrob(r = grid::unit(num("radius"), "snpc")
                          , gp = grid::gpar(fill = chr("color")
                                            , col = chr("border_color")
                                            , lwd = num("linewidth") * ggplot2::.pt
                                            , lty = chr("linetype")))
      , x = num("X"), y = num("Y")
      , width = num("W"), height = num("H")
      , hjust = 0.5, vjust = 0.5)

    , shape = {

      shape <- switch(chr("value")
                      , hexagon = shape_hexagon
                      , circle = shape_circle
                      , stop("Unknown shape: ", chr("value"), call. = FALSE))

      cowplot::draw_plot(shape(size = num("size")
                               , border_width = num("border_width")
                               , background = chr("color")
                               , border_color = chr("border_color")
                               , panel_color = chr("panel_color")
                               , panel_size = num("panel_size"))
                         , x = num("X"), y = num("Y")
                         , width = num("size"), height = num("size")
                         , halign = 0.5, valign = 0.5
                         , hjust = 0.5, vjust = 0.5)

    }

    , stop("Unknown layer: ", row$class, call. = FALSE)
  )

}

# All the layers of one label, from the bottom to the top
label_build <- function(rows, label_size, margin, units) {

  rows <- rows[order(as.numeric(rows$nlayer)), ]

  seq_len(nrow(rows)) %>%
    lapply(function(i) {
      label_layer(as.list(rows[i, ]), label_size, margin, units)
    }) %>%
    Reduce(`+`, .)

}

# A layer option that must be a number (NA is kept)
layer_number <- function(x, name) {

  if (is.null(x) || is.na(x) || x %in% "NA") return(NA_real_)

  n <- suppressWarnings(as.numeric(x))

  if (is.na(n)) {
    stop("'", name, "' must be a number, not: ", x, call. = FALSE)
  }

  n

}

# Options for the text layer: "hjust = 0, vjust = 1" or "list(hjust = 0)"
text_options <- function(opts) {

  if (is_blank(opts) || opts %in% c("NA", "NULL")) return(list())

  args <- parse_one(paste0("list(", opts, ")"), opts) %>%
    literal_value(opts)

  # list(hjust = 0) written inside of the list
  if (length(args) == 1 && is.null(names(args)) && is.list(args[[1]])) {
    args <- args[[1]]
  }

  allowed <- c("hjust", "vjust", "lineheight", "alpha", "x", "y", "size"
               , "angle", "color", "colour", "fontfamily", "fontface")

  if (length(args) > 0 && (is.null(names(args)) || !all(names(args) %in% allowed))) {
    stop("Text 'opts' must be named, using: ", paste(allowed, collapse = ", ")
         , call. = FALSE)
  }

  args

}

# magick functions that only transform the image: none of them reads or writes
# files, opens devices or evaluates expressions
image_functions <- c(
  "image_annotate", "image_background", "image_blur", "image_border"
  , "image_canny", "image_channel", "image_charcoal", "image_chop"
  , "image_colorize", "image_contrast", "image_convert", "image_convolve"
  , "image_crop", "image_deskew", "image_despeckle", "image_distort"
  , "image_edge", "image_emboss", "image_enhance", "image_equalize"
  , "image_extent", "image_fill", "image_flatten", "image_flip", "image_flop"
  , "image_frame", "image_implode", "image_lat", "image_level", "image_median"
  , "image_modulate", "image_morphology", "image_motion_blur", "image_negate"
  , "image_noise", "image_normalize", "image_oilpaint", "image_ordered_dither"
  , "image_orient", "image_page", "image_quantize", "image_reducenoise"
  , "image_repage", "image_resize", "image_rotate", "image_sample"
  , "image_scale", "image_shade", "image_shadow", "image_shear", "image_strip"
  , "image_threshold", "image_transparent", "image_trim"
)

# Apply "image_rotate(90)" to an image without evaluating the text
image_apply_option <- function(image, opt) {

  steps <- pipe_steps(parse_one(opt, opt))

  for (step in steps) {

    fun <- if (is.call(step)) step[[1]] else step

    # magick::image_rotate(90)
    if (is.call(fun) && length(fun) == 3 && identical(fun[[1]], as.name("::")) &&
        identical(as.character(fun[[2]]), "magick")) {
      fun <- fun[[3]]
    }

    name <- if (is.name(fun)) as.character(fun) else ""

    if (!name %in% image_functions) {
      stop("Image option not allowed: ", opt
           , "\nUse magick functions that transform the image, e.g. image_rotate(90)"
           , call. = FALSE)
    }

    args <- if (is.call(step)) lapply(as.list(step)[-1], literal_value, text = opt) else list()

    # ImageMagick reads the content of a file with "@file"
    if (any(grepl("^[[:space:]]*@", unlist(args)))) {
      stop("Image option not allowed: ", opt, call. = FALSE)
    }

    image <- do.call(getExportedValue("magick", name), c(list(image), args))

  }

  image

}

# a() %>% b() as a list of calls
pipe_steps <- function(expr) {

  if (is.call(expr) && identical(expr[[1]], as.name("%>%"))) {
    c(pipe_steps(expr[[2]]), pipe_steps(expr[[3]]))
  } else {
    list(expr)
  }

}

# Text to one R expression. parse() does not run the code.
parse_one <- function(code, text) {

  expr <- tryCatch(parse(text = code, keep.source = FALSE), error = function(e) NULL)

  if (length(expr) != 1) stop("Invalid option: ", text, call. = FALSE)

  expr[[1]]

}

# Value of an expression made only of constants, c() and list().
# Anything else (function calls, variables) is an error.
literal_value <- function(expr, text) {

  if (is.null(expr) || (is.atomic(expr) && length(expr) == 1)) return(expr)

  # T and F
  if (identical(expr, as.name("T"))) return(TRUE)
  if (identical(expr, as.name("F"))) return(FALSE)

  if (is.call(expr) && is.name(expr[[1]])) {

    fun <- as.character(expr[[1]])
    args <- lapply(as.list(expr)[-1], literal_value, text = text)

    if (fun == "list") return(args)
    if (fun == "c") return(unlist(args))
    if (fun == "(" ) return(args[[1]])
    if (fun %in% c("-", "+") && length(args) == 1 && is.numeric(args[[1]])) {
      return(if (fun == "-") -args[[1]] else args[[1]])
    }

  }

  stop("Only constant values are allowed in the options: ", text, call. = FALSE)

}

# Image source: an URL or a file that exists. ImageMagick gives a special
# meaning to other names ("msl:file", "|command"), so they are rejected.
image_source <- function(image) {

  if (!is.character(image)) return(image)

  image <- trimws(image)

  if (length(image) != 1 || is.na(image)) {
    stop("The image must be one file path or URL", call. = FALSE)
  }

  # scripts of ImageMagick, not images
  if (grepl("\\.(msl|mvg)([^[:alnum:]]|$)", image, ignore.case = TRUE)) {
    stop("Image format not allowed: ", image, call. = FALSE)
  }

  # magick only downloads URLs with the scheme in lower case
  if (grepl("^https?://[^[:space:]<>]+$", image, ignore.case = TRUE)) {
    return(sub("^(https?)", "\\L\\1", image, ignore.case = TRUE, perl = TRUE))
  }

  # "animation.gif[0]" is the first frame of the file
  frame <- ""
  path <- image

  if (!file.exists(path) && grepl("\\[[-,0-9]+\\]$", path)) {
    path <- sub("\\[[-,0-9]+\\]$", "", image)
    frame <- substring(image, nchar(path) + 1)
  }

  if (!file.exists(path) || dir.exists(path)) {
    stop("Image not found: ", image, call. = FALSE)
  }

  # an absolute path can not be read as a "format:" prefix
  paste0(normalizePath(path, winslash = "/"), frame)

}
