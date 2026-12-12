test_that("label_save y label_load conservan el diseno", {
  l <- make_label(3) %>% include_line(from = c(0, 0), to = c(1, 1))
  f <- tempfile(fileext = ".json")
  on.exit(unlink(f), add = TRUE)
  label_save(l, f)
  l2 <- label_load(f)
  expect_equal(l2$opts, l$opts)
  expect_equal(nrow(l2$data), 3)
  expect_equal(l2$data$genotypes, l$data$genotypes)
})

test_that("label_save puede omitir los datos y label_load acepta datos nuevos", {
  f <- tempfile(fileext = ".json")
  on.exit(unlink(f), add = TRUE)
  label_save(make_label(3), f, data = FALSE)
  expect_true(is.na(label_load(f)$data))
  l <- label_load(f, data = utils::head(fieldbook, 5))
  expect_equal(nrow(l$data), 5)
})

test_that("label_load rechaza archivos que no son disenos", {
  f <- tempfile(fileext = ".json")
  on.exit(unlink(f), add = TRUE)
  jsonlite::write_json(list(a = 1), f)
  expect_error(label_load(f), "Not a huito")
})

test_that("label_load importa disenos de Tocapu", {
  design <- list(
    meta = list(app = "Tocapu", version = 2)
    , label = list(width = 5.08, height = 5.08, bg = "white", border_color = "#000000", border_width = 0)
    , mode = "sticker"
    , sticker = list(border_color = "#000000", border_width = 3, panel_color = "#0000FF")
    , layer_order = list(list(type = "img", id = 1), list(type = "text", id = 1), list(type = "qr", id = 1))
    , texts = list(`1` = list(source = "genotypes", manual = "", font = "sans", face = "bold"
                              , x = 2.5, y = 1, size = 12, color = "red", angle = 0
                              , prefix = "G: ", prefix_layout = "inline", color_mode = "fixed"))
    , images = list(`1` = list(type = "url", url = "https://example.org/logo.png"
                               , x = 2.5, y = 3, w = 2, h = 2, angle = 90))
    , qrs = list(`1` = list(source = "Manual", manual = "huito", x = 4, y = 1, size = 1))
  )
  f <- tempfile(fileext = ".json")
  on.exit(unlink(f), add = TRUE)
  jsonlite::write_json(design, f, auto_unbox = TRUE)

  l <- label_load(f, data = utils::head(fieldbook, 2))
  el <- l$opts %>% dplyr::distinct(.data$element, .data$nlayer)
  # orden de tocapu: imagen, marco hexagonal, texto, QR
  expect_equal(el$element, c("label", "image", "shape", "text", "barcode"))
  txt <- l$opts[l$opts$element == "text", ]
  expect_true(all(txt$type == "dynamic"))
  expect_equal(unlist(txt$value[txt$option == "prefix"]), "G: ")
  img <- l$opts[l$opts$element == "image", ]
  expect_equal(unlist(img$value[img$option == "opts"]), "image_rotate(90)")
})

test_that("label_load lee el sticker circular y Code 128 de Tocapu", {
  design <- list(
    meta = list(app = "Tocapu", version = 2)
    , label = list(width = 5.08, height = 5.08)
    , mode = "sticker"
    , sticker = list(shape = "circle", border_width = 3)
    , layer_order = list(list(type = "qr", id = 1))
    , qrs = list(`1` = list(source = "Manual", manual = "HUITO-01", x = 2.5, y = 2.5, size = 3, code = "code128"))
  )
  f <- tempfile(fileext = ".json")
  on.exit(unlink(f), add = TRUE)
  jsonlite::write_json(design, f, auto_unbox = TRUE)
  l <- label_load(f)
  shape <- l$opts[l$opts$element == "shape", ]
  expect_equal(unlist(shape$value[shape$option == "value"]), "circle")
  bc <- l$opts[l$opts$element == "barcode", ]
  expect_equal(unlist(bc$value[bc$option == "code"]), "code128")
  expect_equal(unlist(bc$value[bc$option == "size"]), "3*1.05")
})
