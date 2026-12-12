test_that("huito_app devuelve la direccion de Tocapu sin abrirla", {
  expect_equal(huito_app(open = FALSE), "https://vyxugo.shinyapps.io/tocapu/")
})
