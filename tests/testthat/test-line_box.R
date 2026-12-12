test_that("include_line e include_box agregan capas", {
  l <- label_layout(size = c(10, 2.5)) %>%
    include_line(from = c(1, 1), to = c(9, 1)) %>%
    include_box(position = c(5, 1.25), size = c(9, 2), radius = 0.2)
  expect_setequal(unique(l$opts$element), c("label", "line", "box"))
  expect_equal(sort(unique(l$opts$nlayer)), c(0, 1, 2))
})

test_that("las coordenadas se validan", {
  base <- label_layout(size = c(10, 2.5))
  expect_error(include_line(base, from = c(1, 1)), "to")
  expect_error(include_line(base, from = 1, to = c(1, 2)), "two numbers")
  expect_error(include_box(base, position = c(1, 1), size = NA), "size")
})

test_that("una etiqueta con linea y recuadro se imprime", {
  skip_on_cran()
  out <- file.path(tempdir(), "huito_linebox")
  on.exit(unlink(paste0(out, ".pdf")), add = TRUE)
  l <- label_layout(data = utils::head(fieldbook, 2), size = c(10, 2.5)) %>%
    include_box(position = c(5, 1.25), size = c(9.6, 2.1), radius = 0.1, background = "yellow") %>%
    include_line(from = c(0.5, 1), to = c(9.5, 1), linetype = "dashed") %>%
    include_text(value = "genotypes", position = c(5, 1.7))
  label_print(l, mode = "complete", filename = out)
  expect_true(file.exists(paste0(out, ".pdf")))
})
