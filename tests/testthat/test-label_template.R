test_that("label_template lista y devuelve plantillas", {
  all <- label_template()
  expect_s3_class(all, "data.frame")
  expect_true(all(c("L7160", "5160") %in% all$name))
  t <- label_template("l7160")
  expect_s3_class(t, "huito_template")
  expect_equal(t$size, c(6.35, 3.81))
  expect_equal(t$ncol * t$nrow, 21)
  expect_error(label_template("no-existe"), "Unknown template")
})

test_that("las plantillas incluidas quedan centradas en la hoja", {
  t <- huito_templates()
  right <- t$paper_width - t$left - t$ncol * t$width - (t$ncol - 1) * t$hgap
  bottom <- t$paper_height - t$top - t$nrow * t$height - (t$nrow - 1) * t$vgap
  expect_equal(right, t$left, tolerance = 0.01)
  expect_equal(bottom, t$top, tolerance = 0.01)
})

test_that("una plantilla propia se centra y se valida", {
  t <- label_template(size = c(4, 2), ncol = 4, nrow = 10)
  expect_equal(t$left, (21 - 16) / 2)
  expect_error(label_template(size = c(10, 2), ncol = 4, nrow = 1), "do not fit")
})

test_that("label_print con plantilla crea paginas del tamano de la hoja", {
  skip_on_cran()
  out <- file.path(tempdir(), "huito_tpl")
  on.exit(unlink(paste0(out, ".pdf")), add = TRUE)
  l <- label_layout(data = utils::head(fieldbook, 25), size = c(6.35, 3.81)) %>%
    include_text(value = "genotypes", position = c(3.2, 1.9))
  label_print(l, mode = "complete", filename = out, template = "L7160")
  pdf <- paste0(out, ".pdf")
  expect_equal(pdftools::pdf_info(pdf)$pages, 2) # 25 etiquetas, 21 por hoja
  size_cm <- pdftools::pdf_pagesize(pdf)[1, c("width", "height")] / 72 * 2.54
  expect_equal(unname(unlist(size_cm)), c(21, 29.7), tolerance = 0.01)
})
