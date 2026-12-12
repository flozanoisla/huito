#' Fonts import
#'
#' Import fonts from Google fonts
#'
#' @param fonts fonts names
#'
#' @details
#'
#' For more fonts visit: https://fonts.google.com/
#'
#' Fonts included in the package (e.g. "Permanent Marker") are loaded from
#' the package, without internet. Other fonts are downloaded from Google
#' Fonts; when a font cannot be downloaded (e.g. offline) a warning is given
#' and the labels use the default font instead.
#'
#' @return The names of the fonts that were loaded, invisibly
#'
#' @export
#'

huito_fonts <- function(fonts = NA
                         ) {

  if(any(is.null(fonts)) || any(is.na(fonts)) || any(fonts == "")) {
    stop("Add fonts from Google fonts")
  }

  fonts <- unique(stats::na.omit(as.character(fonts)))

  loaded <- vapply(fonts, function(font) {

    local <- bundled_font(font)

    if (!is.null(local)) {
      sysfonts::font_add(family = font, regular = local)
      return(TRUE)
    }

    tryCatch({
      sysfonts::font_add_google(name = font)
      TRUE
    }, error = function(e) {
      warning("Font '", font, "' could not be loaded (", conditionMessage(e)
              , "); the default font is used instead", call. = FALSE)
      FALSE
    })

  }, logical(1))

  invisible(fonts[loaded])

}

# Regular font file shipped in inst/fonts, or NULL
bundled_font <- function(font) {

  dir <- system.file("fonts", gsub("[[:space:]]+", "_", font), package = "huito")

  if (!nzchar(dir)) return(NULL)

  file <- list.files(dir, pattern = "-Regular\\.(ttf|otf)$", full.names = TRUE)

  if (length(file) == 0) NULL else file[1]

}
