test_that("label_print en modo complete crea un PDF", {
  skip_on_cran()
  out <- file.path(tempdir(), "huito_test")
  on.exit(unlink(paste0(out, ".pdf")), add = TRUE)

  res <- suppressWarnings(label_print(make_label(3), mode = "complete"
                                      , filename = out, nlabels = 3))
  pdf <- paste0(out, ".pdf")
  expect_true(file.exists(pdf))
  expect_gte(pdftools::pdf_info(pdf)$pages, 1)
})

test_that("label_print reparte en varias paginas cuando no caben", {
  skip_on_cran()
  out <- file.path(tempdir(), "huito_pages")
  on.exit(unlink(paste0(out, ".pdf")), add = TRUE)

  # hoja de 10 x 2.6 cm: cabe 1 etiqueta por pagina
  suppressWarnings(label_print(make_label(3), mode = "complete", filename = out
                               , paper = c(10.1, 2.6), margin = 0, nlabels = 3))
  expect_equal(pdftools::pdf_info(paste0(out, ".pdf"))$pages, 3)
})

test_that("label_print en modo sample no falla", {
  skip_on_cran()
  expect_no_error(suppressWarnings(label_print(make_label(2), mode = "sample")))
})
