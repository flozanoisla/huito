#' Image import
#'
#' Import images and apply R magick functions
#'
#' @param image image path or URL
#' @param opts R magick functions by layers, e.g. `"image_rotate(90)"`. Only
#'   functions that transform the image are allowed, with constant values as
#'   arguments
#'
#' @return image
#'
#' @export
image_import <- function(image
                         , opts = NA
) {
  
  # test --------------------------------------------------------------------
  
  if (FALSE) {
    
    image = "https://huito.inkaverse.com/img/scale.pdf"
    
    opts = NA
    
    opts = list(
      "image_rotate(90)"
      , "image_flip()"
      , "image_charcoal()"
    )
    
    opts <- "image_rotate(90)"
    
  }
  
  # -------------------------------------------------------------------------
  
  opts <- if(any(is.null(opts)) || any(is.na(opts)) || any(opts == "") || any(opts == "NA")) {
    NA
  } else if(is.character(opts) || is.list(opts)) {
    opts %>%
      gsub("[[:space:]]", "", .) %>%
      strsplit(., "[*]") %>%
      unlist() 
  } 
  
  image <- image_source(image)
  
  is_pdf <- is.character(image) && grepl("\\.pdf(\\?.*)?$", image, ignore.case = TRUE)
  
  img <- if(is_pdf) { 
    
    magick::image_read_pdf(image, density = 300)
    
  } else {
    
    magick::image_read(image)
    
  }
  
  for (opt in opts[!is.na(opts)]) {
    
    img <- image_apply_option(img, opt)
    
  }
  
  return(img)
  
}
