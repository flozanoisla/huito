test_that("la tabla Code 128 cumple las reglas del estandar", {
  p <- code128_patterns
  expect_length(p, 107)
  expect_length(unique(p), 107)
  w <- lapply(strsplit(p, ""), as.integer)
  expect_true(all(vapply(w[1:106], sum, numeric(1)) == 11))
  expect_equal(sum(w[[107]]), 13)
  # barras suman par y espacios impar en cada simbolo
  expect_true(all(vapply(w[1:106], function(x) sum(x[c(1, 3, 5)]) %% 2 == 0, logical(1))))
  expect_true(all(vapply(w[1:106], function(x) sum(x[c(2, 4, 6)]) %% 2 == 1, logical(1))))
})

test_that("digito de control segun el ejemplo de referencia", {
  # 123456 en code set C: 105 + 12*1 + 34*2 + 56*3 = 353, 353 %% 103 = 44
  expect_equal(code128_values("123456"), c(105, 12, 34, 56, 44, 106))
  expect_equal(code128_values("A")[1], 104)
})

test_that("barcode_code128 valida el texto", {
  expect_s3_class(barcode_code128("HUITO-01"), "ggplot")
  expect_error(barcode_code128(""), "non-empty")
  expect_error(barcode_code128("año"), "ASCII")
})

test_that("include_barcode guarda la simbologia", {
  l <- label_layout(size = c(10, 2.5)) %>%
    include_barcode(value = "x", size = c(5, 1), position = c(5, 1), code = "code128")
  expect_equal(unlist(l$opts$value[l$opts$option == "code"]), "code128")
  expect_error(label_layout(size = c(10, 2.5)) %>%
                 include_barcode(value = "x", size = c(5, 1), code = "pdf417"))
})
