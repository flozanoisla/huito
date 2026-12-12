test_that("barcode_qr devuelve un ggplot", {
  expect_s3_class(barcode_qr("huito"), "ggplot")
})

test_that("shape_hexagon devuelve un ggplot", {
  expect_s3_class(shape_hexagon(), "ggplot")
})

test_that("huito_fonts exige al menos una fuente", {
  expect_error(huito_fonts(NA), "Add fonts")
  expect_error(huito_fonts(""), "Add fonts")
})
