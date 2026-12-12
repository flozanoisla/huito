#' Barcode layer
#'
#' Insert barcode in label
#'
#' @param label label output
#' @param type type of entry: dynamic or static
#' @param units units for the label options
#' @param size image size
#' @param position position coordinate
#' @param color bar color (string: "black"; "auto" means black)
#' @param value column or path
#' @param code barcode symbology: "qr" (QR code) or "code128" (linear
#'   Code 128) (string: "qr")
#'
#' @return data frame
#'
#' @export
#'
#' @examples
#'
#' library(huito)
#'
#' label <- label_layout(data = fieldbook
#'                       , size = c(10, 2.5)
#'                       ) %>%
#'   include_barcode(value = "barcode"
#'                   , code = "code128"
#'                   , size = c(6, 1.2)
#'                   , position = c(5, 1.6)
#'                   ) %>%
#'   include_text(value = "barcode"
#'                , position = c(5, 0.5)
#'                , size = 8
#'                )
#'
#' label %>% label_print(mode = "sample")
#'

include_barcode <- function(label
                  , value
                  , size
                  , position = NA
                  , type = "static"
                  , color = "auto"
                  , units = "cm"
                  , code = "qr"
                  ) {

  # test --------------------------------------------------------------------

  if (FALSE) {

    value = "https://inkaverse.com/reference/figures/logo.png"
    size = c(2, 2)
    position = NA
    type = "static"
    color = "auto"
    units = "cm"

  }

  # param -------------------------------------------------------------------

  value <- if(any(is.null(value)) || any(is.na(value)) || any(value == "")) {
    "https://inkaverse.com"
  } else {value}

  type <- if(value %in% names(label$data)) {
    "dynamic"
  } else {"static"}

  size <- if(any(is.null(size)) || any(is.na(size)) || any(size == "")) {
    rep(2.5, times = 2)
  } else if(is.character(size)) {
    size %>%
      gsub("[[:space:]]", "", .) %>%
      strsplit(., "[*]") %>%
      unlist() %>% as.numeric()
  } else {size}

  position <- if(any(is.null(position)) || any(is.na(position)) || any(position == "")) {
    c(0, 0)
  } else if(is.character(position)) {
    position %>%
      gsub("[[:space:]]", "", .) %>%
      strsplit(., "[*]") %>%
      unlist() %>% as.numeric()
  } else {position}

  # -------------------------------------------------------------------------

  color <- if(any(is.null(color)) || any(is.na(color)) || any(color == "") || any(color == "auto")) {
    "black"
  } else {color}

  code <- match.arg(tolower(code), c("qr", "code128"))

# options -----------------------------------------------------------------

  opt <- list(value = value
              , size = size %>% paste0(collapse = "*")
              , position = position %>% paste0(collapse = "*")
              , color = color
              , units = units
              , code = code
              ) %>%
    tibble::enframe(name = "option") %>%
    dplyr::mutate(element = "barcode") %>%
    dplyr::mutate(type = type) %>%
    dplyr::select("element", "type", dplyr::everything()) %>%
    dplyr::bind_rows(label$opts, .) %>%
    dplyr::mutate(nlayer = dplyr::case_when(
      is.na(nlayer) ~ length(unique(nlayer)) - 1
      , TRUE ~ nlayer
    ))

  # result ------------------------------------------------------------------

  result <- list(opts = opt
                 , data = label$data)

}
