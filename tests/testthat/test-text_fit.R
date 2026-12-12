test_that("text_fit reduce solo los textos que no caben", {
  short <- text_fit("abc", size = 12, max_width = 10)
  long <- text_fit(strrep("texto largo ", 10), size = 12, max_width = 3)
  expect_equal(short, 12)
  expect_lt(long, 12)
  expect_gt(long, 0)
  expect_equal(text_fit("abc", size = 12, max_width = NA), 12)
})

test_that("include_text guarda max_width", {
  l <- label_layout(size = c(10, 2.5)) %>%
    include_text(value = "hola", position = c(5, 1), max_width = 4)
  expect_equal(unlist(l$opts$value[l$opts$option == "max_width"]), 4)
})
