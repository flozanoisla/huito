# Los valores del fieldbook y de los disenos son datos: nunca se ejecutan

print_quiet <- function(label, out) {
  suppressWarnings(label_print(label, mode = "complete", filename = out, format = "png", dpi = 72))
}

# codigo que crea un archivo si llega a ejecutarse
marker_code <- function(marker) {
  paste0("file.create(\"", normalizePath(marker, winslash = "/", mustWork = FALSE), "\")")
}

# cambia una opcion del diseno como lo haria un .json editado a mano
set_opt <- function(label, element, option, value) {
  i <- which(label$opts$element == element & label$opts$option == option)
  label$opts$value[i] <- list(value)
  label
}

test_that("un valor del fieldbook no ejecuta codigo", {
  marker <- tempfile("marker")
  out <- tempfile("label")
  code <- marker_code(marker)
  bad <- c(paste0("puno', vjust={", code, "; 0.5}, colour='black")
           , paste0("x'), ", code, ", c('"))
  data <- data.frame(genotypes = bad)

  text <- label_layout(data = data, size = c(10, 2.5)) %>%
    include_text(value = "genotypes", position = c(5, 1), max_width = 5)
  qr <- label_layout(data = data, size = c(10, 2.5)) %>%
    include_barcode(value = "genotypes", size = c(2, 2), position = c(5, 1))
  image <- label_layout(data = data, size = c(10, 2.5)) %>%
    include_image(value = "genotypes", size = c(2, 2), position = c(5, 1))

  expect_no_error(print_quiet(text, out))
  expect_no_error(print_quiet(qr, out))
  expect_error(print_quiet(image, out), "Image not found")
  expect_false(file.exists(marker))
})

test_that("las opciones de un diseno .json no ejecutan codigo", {
  marker <- tempfile("marker")
  out <- tempfile("label")
  code <- marker_code(marker)
  base <- make_label(1) %>%
    include_image(value = system.file("img", "inkaverse.png", package = "huito")
                  , size = c(1, 1), position = c(3, 1)) %>%
    include_line(from = c(0, 0), to = c(1, 1)) %>%
    include_box(position = c(5, 1), size = c(1, 1))

  num <- paste0("{", code, "; 1}")
  str <- paste0("black', x = {", code, "; 1}, y = '")

  attacks <- list(
    c("text", "size", num), c("text", "angle", num), c("text", "position", paste0(num, "*1"))
    , c("text", "opts", paste0("hjust = ", num)), c("text", "opts", paste0("hjust = 0), ", code, ", list(1"))
    , c("text", "opts", paste0("hjust = 0); ", code, "; list(1"))
    , c("text", "color", str), c("text", "font", str), c("text", "fontface", str), c("text", "prefix", str)
    , c("barcode", "code", paste0("qr('a'); ", code, "; barcode_qr")), c("barcode", "size", paste0("1*", num))
    , c("barcode", "color", str)
    , c("image", "opts", code), c("image", "opts", paste0("image_rotate(", code, ")"))
    , c("image", "size", paste0(num, "*1"))
    , c("shape", "value", paste0("hexagon(); ", code, "; shape_hexagon")), c("shape", "panel_size", num)
    , c("shape", "border_width", num)
    , c("line", "linewidth", num), c("line", "to", paste0(num, "*1")), c("line", "linetype", str)
    , c("box", "radius", num), c("box", "color", str)
    , c("label", "border_width", num), c("label", "border_color", str), c("label", "color", str)
  )

  for (a in attacks) {
    f <- tempfile(fileext = ".json")
    label_save(set_opt(base, a[1], a[2], a[3]), f)
    try(print_quiet(label_load(f), out), silent = TRUE)
    expect_false(file.exists(marker), info = paste(a, collapse = " | "))
  }
  while (grDevices::dev.cur() > 1) grDevices::dev.off()
  showtext::showtext_auto(enable = FALSE)
})

test_that("comillas y barras se imprimen como texto", {
  values <- c("O'Neill", "a \"b\"", "C:\\Users\\x", "50% {x} #1")
  for (v in values) {
    row <- list(class = "text", nlayer = "1", value = v, prefix = "G: ", X = "1", Y = "1"
                , size = "10", angle = "0", font = "sans", fontface = "plain"
                , color = "black", opts = NA, max_width = NA_real_)
    layer <- label_layer(row, c(10, 2.5), rep(0, 4), "cm")
    layer <- if (inherits(layer, "Layer")) layer else layer[[1]]
    expect_equal(layer$geom_params$grob$label, paste0("G: ", v))
  }
  data <- data.frame(genotypes = values)
  l <- label_layout(data = data, size = c(10, 2.5)) %>%
    include_text(value = "genotypes", position = c(5, 1)) %>%
    include_barcode(value = "genotypes", size = c(2, 2), position = c(1, 1))
  expect_no_error(print_quiet(l, tempfile("label")))
})

test_that("text_options acepta solo constantes con nombre", {
  expect_equal(text_options(NA), list())
  expect_equal(text_options("list(hjust = 0, vjust = 1)"), list(hjust = 0, vjust = 1))
  expect_equal(text_options("hjust = -0.5"), list(hjust = -0.5))
  expect_error(text_options("hjust = Sys.time()"), "constant")
  expect_error(text_options("0.5"), "named")
  expect_error(text_options("label = 'x'"), "named")
})

test_that("image_import aplica solo funciones permitidas", {
  img <- system.file("img", "inkaverse.png", package = "huito")
  size <- magick::image_info(image_import(img))

  rotated <- magick::image_info(image_import(img, "image_rotate(90)"))
  expect_equal(rotated$width, size$height)

  expect_equal(magick::image_info(image_import(img, "image_scale(\"50\") * image_flip()"))$width, 50)
  expect_equal(magick::image_info(image_import(img, "image_scale(50) %>% magick::image_flop()"))$width, 50)
  expect_no_error(image_import(img, list("image_transparent('white')", "image_modulate(brightness = 0)")))

  expect_error(image_import(img, "image_write('x.png')"), "not allowed")
  expect_error(image_import(img, "base::system('id')"), "not allowed")
  expect_error(image_import(img, "magick::image_write('x.png')"), "not allowed")
  expect_error(image_import(img, "image_annotate('@secret.txt')"), "not allowed")
  expect_error(image_import(img, "image_rotate(system('id'))"), "constant")
})

test_that("las rutas especiales de ImageMagick se rechazan", {
  expect_error(image_source("msl:script.txt"), "not found|not allowed")
  expect_error(image_source("|id"), "not found")
  expect_error(image_source("ftp://example.org/a.png"), "not found")
  expect_error(image_source("https://example.org/a.png </svg>"), "not found")
  expect_error(image_source("https://example.org/a.msl?b.png"), "not allowed")
  expect_equal(image_source("HTTPS://example.org/A.png"), "https://example.org/A.png")
  img <- system.file("img", "inkaverse.png", package = "huito")
  expect_equal(image_source(paste0(img, "[0]")), paste0(image_source(img), "[0]"))
})

test_that("label_load no escribe fuera de la carpeta temporal", {
  design <- list(meta = list(app = "Tocapu", version = 2)
                 , label = list(width = 5, height = 5)
                 , layer_order = list(list(type = "img", id = 1))
                 , images = list(`1` = list(data_b64 = "AAAA", file_ext = "/../../evil.R")))
  f <- tempfile(fileext = ".json")
  on.exit(unlink(f), add = TRUE)
  jsonlite::write_json(design, f, auto_unbox = TRUE)
  expect_error(label_load(f), "Invalid image extension")
})
