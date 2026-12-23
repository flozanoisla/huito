#' Tocapu app
#'
#' Open Tocapu, the web app to design huito labels and stickers without code:
#' drag texts, images and QR codes on the label and export the design.
#' Designs exported from Tocapu (.json) can be loaded with [label_load()].
#' In RStudio, it is also available in the Addins menu as "Tocapu".
#'
#' @param open open the app in the browser (logical: TRUE in interactive
#'   sessions)
#'
#' @return The app URL, invisibly
#'
#' @export
#'
#' @examples
#'
#' \dontrun{
#' huito_app()
#' }
#'

huito_app <- function(open = interactive()) {

  url <- "https://tocapu.inkaverse.com/"

  if (isTRUE(open)) utils::browseURL(url)

  invisible(url)

}
