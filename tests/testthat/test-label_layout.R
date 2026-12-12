test_that("label_layout devuelve una lista con opts y data", {
  l <- label_layout(size = c(10, 2.5))
  expect_type(l, "list")
  expect_named(l, c("opts", "data"))
  expect_s3_class(l$opts, "tbl_df")
  expect_true(all(c("element", "type", "option", "value", "nlayer") %in% names(l$opts)))
  expect_true(all(l$opts$element == "label"))
  expect_true(all(l$opts$nlayer == 0))
})

test_that("label_layout guarda los datos como tibble", {
  l <- label_layout(data = utils::head(fieldbook, 3), size = c(10, 2.5))
  expect_s3_class(l$data, "tbl_df")
  expect_equal(nrow(l$data), 3)
})
