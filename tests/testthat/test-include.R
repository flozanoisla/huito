test_that("cada include_* agrega una capa nueva", {
  l <- make_label()
  layers <- unique(l$opts$nlayer[l$opts$element != "label"])
  expect_equal(sort(layers), c(1, 2, 3))
  expect_setequal(unique(l$opts$element), c("label", "text", "barcode", "shape"))
})

test_that("una columna de los datos se marca como dinamica", {
  l <- make_label()
  txt <- l$opts[l$opts$element == "text", ]
  expect_true(all(txt$type == "dynamic"))
})

test_that("un valor que no es columna se marca como estatico", {
  l <- label_layout(data = utils::head(fieldbook, 2), size = c(10, 2.5)) %>%
    include_text(value = "Texto fijo", position = c(5, 1))
  txt <- l$opts[l$opts$element == "text", ]
  expect_true(all(txt$type == "static"))
})
