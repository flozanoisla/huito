test_that("format = 'png' crea una imagen por pagina", {
  skip_on_cran()
  out <- file.path(tempdir(), "huito_png")
  files <- label_print(make_label(3), mode = "complete", filename = out
                       , format = "png", dpi = 50, paper = c(10.1, 2.6), margin = 0)
  on.exit(unlink(files), add = TRUE)
  expect_length(files, 3)
  expect_true(all(file.exists(files)))
})

test_that("format = 'zpl' crea un bloque por etiqueta", {
  skip_on_cran()
  out <- file.path(tempdir(), "huito_zpl")
  file <- label_print(make_label(3), mode = "complete", filename = out
                      , format = "zpl", dpi = 100)
  on.exit(unlink(file), add = TRUE)
  zpl <- readLines(file)
  expect_equal(sum(zpl == "^XA"), 3)
  expect_equal(sum(zpl == "^XZ"), 3)
})

test_that("zpl_bitmap codifica bien los bits", {
  m <- matrix(FALSE, nrow = 2, ncol = 10)
  m[1, 1] <- TRUE   # primer bit -> 0x80
  m[2, 10] <- TRUE  # bit 10 -> segundo byte, 0x40
  z <- zpl_bitmap(m)
  expect_match(z, "\\^PW10\n\\^LL2\n")
  expect_match(z, "\\^GFA,4,4,2,80000040\\^FS")
})
