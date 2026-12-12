#' Barcode Code 128
#'
#' Linear barcode (Code 128) as a ggplot2 object. Strings made only of an even
#' number of digits (4 or more) are encoded with the compact code set C; any
#' other printable ASCII text is encoded with code set B.
#'
#' @param text text to encode (string)
#' @param color bar color (string: "black")
#' @param alpha bar transparency (numeric: 1)
#' @param quiet_zone white margin at each side, in modules (numeric: 10)
#'
#' @return ggplot
#'
#' @export
#'
#' @examples
#'
#' library(huito)
#'
#' barcode_code128("HUITO-2025-001")
#'

barcode_code128 <- function(text
                            , color = "black"
                            , alpha = 1
                            , quiet_zone = 10
                            ) {

  bars <- code128_bars(text)

  modules <- as.integer(strsplit(bars, "")[[1]])
  ends <- cumsum(modules)
  starts <- ends - modules
  is_bar <- seq_along(modules) %% 2 == 1

  dt <- data.frame(xmin = starts[is_bar] + quiet_zone
                   , xmax = ends[is_bar] + quiet_zone)

  total <- sum(modules) + 2 * quiet_zone

  ggplot(dt) +
    geom_rect(aes(xmin = .data$xmin, xmax = .data$xmax, ymin = 0, ymax = 1)
              , fill = color
              , alpha = alpha
              ) +
    scale_x_continuous(limits = c(0, total), expand = c(0, 0)) +
    scale_y_continuous(limits = c(0, 1), expand = c(0, 0)) +
    theme_void() +
    theme(legend.position = "none")

}

# Code 128 internals -------------------------------------------------------

# Bar/space widths for symbol values 0-106 (106 = stop).
code128_patterns <- c(
  "212222", "222122", "222221", "121223", "121322", "131222", "122213"
  , "122312", "132212", "221213", "221312", "231212", "112232", "122132"
  , "122231", "113222", "123122", "123221", "223211", "221132", "221231"
  , "213212", "223112", "312131", "311222", "321122", "321221", "312212"
  , "322112", "322211", "212123", "212321", "232121", "111323", "131123"
  , "131321", "112313", "132113", "132311", "211313", "231113", "231311"
  , "112133", "112331", "132131", "113123", "113321", "133121", "313121"
  , "211331", "231131", "213113", "213311", "213131", "311123", "311321"
  , "331121", "312113", "312311", "332111", "314111", "221411", "431111"
  , "111224", "111422", "121124", "121421", "141122", "141221", "112214"
  , "112412", "122114", "122411", "142112", "142211", "241211", "221114"
  , "413111", "241112", "134111", "111242", "121142", "121241", "114212"
  , "124112", "124211", "411212", "421112", "421211", "212141", "214121"
  , "412121", "111143", "111341", "131141", "114113", "114311", "411113"
  , "411311", "113141", "114131", "311141", "411131", "211412", "211214"
  , "211232", "2331112"
)

# Symbol values (start, data, checksum, stop) for a text
code128_values <- function(text) {

  text <- as.character(text)

  if (length(text) != 1 || is.na(text) || !nzchar(text)) {
    stop("Code 128 needs a non-empty text", call. = FALSE)
  }

  codes <- utf8ToInt(text)

  if (any(codes < 32 | codes > 126)) {
    stop("Code 128 only supports printable ASCII characters", call. = FALSE)
  }

  if (grepl("^[0-9]+$", text) && nchar(text) >= 4 && nchar(text) %% 2 == 0) {
    start <- 105
    pairs <- substring(text, seq(1, nchar(text), 2), seq(2, nchar(text), 2))
    data <- as.integer(pairs)
  } else {
    start <- 104
    data <- codes - 32
  }

  check <- (start + sum(seq_along(data) * data)) %% 103

  c(start, data, check, 106)

}

# Module widths string (bar, space, bar, ...) for a text
code128_bars <- function(text) {

  paste0(code128_patterns[code128_values(text) + 1], collapse = "")

}
