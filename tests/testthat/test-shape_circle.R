test_that("shape_circle devuelve un ggplot", {
  expect_s3_class(shape_circle(), "ggplot")
  expect_error(shape_circle(size = NA), "circle size")
})

test_that("include_shape acepta circle y rechaza formas desconocidas", {
  base <- label_layout(size = c(5, 5))
  l <- include_shape(base, value = "circle", size = 5, position = c(2.5, 2.5))
  opts <- l$opts[l$opts$element == "shape", ]
  expect_equal(unlist(opts$value[opts$option == "value"]), "circle")
  # el panel se ajusta a cada forma
  expect_equal(unlist(opts$value[opts$option == "panel_size"]), 5 * 1.002)
  hex <- include_shape(base, value = "hexagon", size = 5)
  hopts <- hex$opts[hex$opts$element == "shape", ]
  expect_equal(unlist(hopts$value[hopts$option == "panel_size"]), 5 * 1.157175)
  expect_error(include_shape(base, value = "triangle", size = 5))
})

test_that("un sticker circular se imprime", {
  skip_on_cran()
  out <- file.path(tempdir(), "huito_circle")
  on.exit(unlink(paste0(out, ".pdf")), add = TRUE)
  l <- label_layout(size = c(5.08, 5.08)) %>%
    include_shape(value = "circle", size = 5.08, position = c(2.54, 2.54)
                  , border_width = 3, panel_color = "blue") %>%
    include_text(value = "huito", position = c(2.54, 2.54), size = 20)
  label_print(l, mode = "complete", filename = out, paper = c(5.08, 5.08), margin = 0)
  expect_true(file.exists(paste0(out, ".pdf")))
})

test_that("el panel no cubre el interior del circulo", {
  skip_on_cran()
  f <- tempfile(fileext = ".png")
  on.exit(unlink(f), add = TRUE)
  p <- shape_circle(size = 1, background = NA, panel_color = "blue", border_width = 0)
  ggplot2::ggsave(f, p, width = 2, height = 2, units = "cm", dpi = 100, bg = "white")
  px <- as.integer(magick::image_data(magick::image_read(f), channels = "rgb"))
  mid <- round(dim(px)[1:2] / 2)
  centro <- px[mid[1], mid[2], ]
  esquina <- px[2, 2, ]
  expect_equal(centro, c(255, 255, 255)) # blanco: hueco
  expect_equal(esquina, c(0, 0, 255))    # azul: panel
})
