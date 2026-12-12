# Font size (pt) that keeps a text within max_width (label units).
# Never grows the text, only shrinks it.
text_fit <- function(text, size, max_width, font = "sans", fontface = "plain", units = "cm") {

  size <- as.numeric(size)
  max_width <- as.numeric(max_width)

  if (is.na(max_width) || max_width <= 0 || !nzchar(text)) return(size)

  units <- if (is.null(units) || length(units) == 0) "cm" else as.character(units)
  face <- switch(fontface, plain = 1, bold = 2, italic = 3, bold.italic = 4, 1)

  measure <- function(family) {
    grid::convertWidth(
      grid::grobWidth(grid::textGrob(text, gp = grid::gpar(fontsize = size
                                                           , fontfamily = family
                                                           , fontface = face)))
      , unitTo = units
      , valueOnly = TRUE
    )
  }

  # measure on a throw-away device so no Rplots.pdf is left behind
  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off(), add = TRUE)

  width <- tryCatch(measure(font), error = function(e) measure("sans"))

  if (!is.finite(width) || width <= max_width) return(size)

  size * max_width / width

}

# One label as a ZPL block (^GFA monochrome bitmap)
zpl_label <- function(plot, width, height, units, dpi) {

  units <- if (is.null(units) || length(units) == 0) "cm" else as.character(units)

  png_file <- tempfile(fileext = ".png")
  on.exit(unlink(png_file), add = TRUE)

  ggplot2::ggsave(filename = png_file
                  , plot = plot
                  , units = units
                  , width = width
                  , height = height
                  , dpi = dpi
                  , bg = "white"
                  , limitsize = FALSE)

  img <- magick::image_read(png_file) %>%
    magick::image_background("white") %>%
    magick::image_flatten() %>%
    magick::image_convert(colorspace = "gray")

  # as.integer() gives a height x width x channels array, rows top to bottom
  px <- as.integer(magick::image_data(img, channels = "gray"))[, , 1]
  px <- matrix(px, nrow = magick::image_info(img)$height)

  zpl_bitmap(px < 128)

}

# Logical matrix (TRUE = black dot, rows top to bottom) as a ZPL label
zpl_bitmap <- function(black) {

  h <- nrow(black)
  w <- ncol(black)
  bytes_row <- ceiling(w / 8)

  # pad each row to whole bytes
  pad <- bytes_row * 8 - w
  if (pad > 0) black <- cbind(black, matrix(FALSE, nrow = h, ncol = pad))

  weights <- 2^(7:0)

  hex <- vapply(seq_len(h), function(r) {
    bits <- matrix(as.integer(black[r, ]), nrow = 8)
    paste0(sprintf("%02X", colSums(bits * weights)), collapse = "")
  }, character(1))

  total <- bytes_row * h

  paste0("^XA\n"
         , "^PW", w, "\n"
         , "^LL", h, "\n"
         , "^FO0,0^GFA,", total, ",", total, ",", bytes_row, ","
         , paste0(hex, collapse = "")
         , "^FS\n"
         , "^XZ\n")

}
