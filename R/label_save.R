#' Save a label design
#'
#' Save a label design (layers and, optionally, its data) as a JSON file, to
#' reuse or share it. Load it back with [label_load()].
#'
#' @param label label output
#' @param file path of the JSON file (string)
#' @param data include the label data in the file (logical: TRUE)
#'
#' @return The file path, invisibly
#'
#' @export
#'
#' @examples
#'
#' library(huito)
#'
#' label <- label_layout(data = fieldbook, size = c(10, 2.5)) %>%
#'   include_text(value = "genotypes", position = c(5, 1.25), size = 18)
#'
#' file <- tempfile(fileext = ".json")
#' label_save(label, file)
#'
#' label2 <- label_load(file)
#'

label_save <- function(label, file, data = TRUE) {

  if (!is.list(label) || is.null(label$opts)) {
    stop("label must be the output of label_layout() and include_*()", call. = FALSE)
  }

  opts <- label$opts %>%
    dplyr::mutate(value = lapply(.data$value, function(v) if (length(v) == 0) NA else v))

  design <- list(
    meta = list(app = "huito"
                , version = as.character(utils::packageVersion("huito"))
                , saved_at = format(Sys.time(), "%Y-%m-%d %H:%M:%S"))
    , opts = purrr::pmap(opts, function(element, type, option, value, nlayer) {
      list(element = element, type = type, option = option
           , value = value, nlayer = nlayer)
    })
    , data = if (isTRUE(data) && is.data.frame(label$data)) label$data else NULL
  )

  jsonlite::write_json(design, file, auto_unbox = TRUE, pretty = TRUE
                       , null = "null", na = "null", digits = NA)

  invisible(file)

}

#' Load a label design
#'
#' Load a label design saved with [label_save()], or a design exported from
#' the Tocapu app (<https://tocapu.inkaverse.com/>).
#'
#' @param file path of the JSON file (string)
#' @param data data for the labels. It replaces the data saved in the file;
#'   needed for Tocapu designs that use columns (data frame: NULL)
#'
#' @details Tocapu designs keep the label, texts, images, QR codes and the
#'   sticker frame. Texts colored by a column use their fixed color, and Google
#'   fonts must be loaded with [huito_fonts()] before printing.
#'
#' @return label (list with opts and data)
#'
#' @export
#'

label_load <- function(file, data = NULL) {

  design <- jsonlite::read_json(file, simplifyVector = FALSE)

  app <- design$meta$app

  if (identical(app, "Tocapu")) {
    return(tocapu_to_label(design, data))
  }

  if (!identical(app, "huito") || is.null(design$opts)) {
    stop("Not a huito or Tocapu design file", call. = FALSE)
  }

  opts <- tibble::tibble(
    element = vapply(design$opts, function(o) o$element, character(1))
    , type = vapply(design$opts, function(o) o$type, character(1))
    , option = vapply(design$opts, function(o) o$option, character(1))
    , value = lapply(design$opts, function(o) json_value(o$value))
    , nlayer = vapply(design$opts, function(o) as.numeric(o$nlayer), numeric(1))
  )

  data <- if (is.data.frame(data)) {
    tibble::as_tibble(data)
  } else if (!is.null(design$data)) {
    jsonlite::fromJSON(jsonlite::toJSON(design$data, auto_unbox = TRUE, null = "null")) %>%
      tibble::as_tibble()
  } else {
    NA
  }

  list(opts = opts, data = data)

}

# JSON value back to the R value stored in label opts
json_value <- function(v) {

  if (is.null(v)) return(NA)
  if (is.list(v) && length(v) > 0 && all(vapply(v, function(x) length(x) == 1 && !is.list(x), logical(1)))) {
    if (is.null(names(v))) return(unlist(v))
  }
  v

}

# Tocapu design (app export, version 2) to a huito label
tocapu_to_label <- function(design, data = NULL) {

  `%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a
  num <- function(x, d) { x <- suppressWarnings(as.numeric(x %||% d)); if (is.na(x)) d else x }

  lb <- design$label %||% list()
  w <- num(lb$width, 5.2)
  h <- num(lb$height, 10)

  label <- label_layout(data = if (is.data.frame(data)) data else NA
                        , size = c(w, h)
                        , border_width = num(lb$border_width, 1)
                        , border_color = lb$border_color %||% "black"
                        , background = lb$bg %||% "white")

  fields <- if (is.data.frame(data)) names(data) else character(0)

  source_value <- function(ly) {
    src <- ly$source %||% "Manual"
    if (identical(src, "Manual")) {
      ly$manual %||% ""
    } else {
      if (!src %in% fields) {
        warning("Column '", src, "' is not in the data: it is printed as text", call. = FALSE)
      }
      src
    }
  }

  add_frame <- function(label) {
    st <- design$sticker %||% list()
    include_shape(label
                  , value = if (identical(st$shape, "circle")) "circle" else "hexagon"
                  , size = min(w, h)
                  , position = c(w / 2, h / 2)
                  , border_color = st$border_color %||% "black"
                  , border_width = num(st$border_width, 3)
                  , panel_color = st$panel_color %||% NA)
  }

  sticker <- identical(design$mode, "sticker")
  frame_done <- !sticker

  for (ref in design$layer_order %||% list()) {

    type <- ref$type %||% ""
    id <- as.character(ref$id)

    # in Tocapu the sticker frame goes over images and under texts and QR codes
    if (!frame_done && !type %in% c("img", "image")) {
      label <- add_frame(label)
      frame_done <- TRUE
    }

    if (type == "text") {

      ly <- design$texts[[id]]
      if (is.null(ly)) next

      if (identical(ly$color_mode, "column")) {
        warning("Text colors by column are not supported: the fixed color is used", call. = FALSE)
      }

      prefix <- ly$prefix %||% ""
      if (nzchar(prefix) && !identical(ly$prefix_layout %||% "inline", "inline")) {
        prefix <- paste0(prefix, "\n")
      }

      label <- include_text(label
                            , value = source_value(ly)
                            , prefix = prefix
                            , position = c(num(ly$x, w / 2), num(ly$y, h / 2))
                            , size = num(ly$size, 10)
                            , font = ly$font %||% NA
                            , fontface = ly$face %||% "plain"
                            , color = ly$color %||% "black"
                            , angle = num(ly$angle, 0))

    } else if (type %in% c("img", "image")) {

      ly <- design$images[[id]]
      if (is.null(ly)) next

      path <- if (!is.null(ly$data_b64) && nzchar(ly$data_b64)) {
        # the extension comes from the file: it must not change the folder
        ext <- as.character(ly$file_ext %||% "png")
        if (!grepl("^[[:alnum:]]{1,5}$", ext)) {
          stop("Invalid image extension in the design file", call. = FALSE)
        }
        f <- tempfile(fileext = paste0(".", ext))
        writeBin(jsonlite::base64_dec(ly$data_b64), f)
        f
      } else {
        ly$url %||% ""
      }

      if (!nzchar(path)) next

      angle <- num(ly$angle, 0)

      label <- include_image(label
                             , value = path
                             , size = c(num(ly$w, 1.5), num(ly$h, 1.5))
                             , position = c(num(ly$x, w / 2), num(ly$y, h / 2))
                             , opts = if (angle != 0) paste0("image_rotate(", angle, ")") else NA)

    } else if (type == "qr") {

      ly <- design$qrs[[id]]
      if (is.null(ly)) next

      size <- num(ly$size, 2)

      code128 <- identical(ly$code, "code128")

      label <- include_barcode(label
                               , value = source_value(ly)
                               , code = if (code128) "code128" else "qr"
                               , size = c(size, if (code128) size * 0.35 else size)
                               , position = c(num(ly$x, w / 2), num(ly$y, h / 2)))

    }

  }

  if (!frame_done) label <- add_frame(label)

  label

}
