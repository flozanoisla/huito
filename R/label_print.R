#' Label print
#'
#' Generate labels based in a data frame
#'
#' @param label Data frame to build the labels or n repeated labels (table/numeric)
#' @param mode Label generation (string: "sample/preview", "complete") 
#' @param filename Labels file name (string: "labels")
#' @param margin Labels margins. margin(numeric vector: t = 0, r = 0, b = 0, l = 0)
#' @param paper Paper size. Default A4 (numeric vector: 21.0 x 29.7)
#' @param units Units for the label options (string: "cm")
#' @param viewer Visualization of the label (logial: FALSE)
#' @param smpres Sample resolution if viewer = TRUE (numeric: 200)
#' @param nlabels Number of labels to generate (numeric: NA)
#' @param dpi Output resolution in dots per inch for rasterized elements
#' @param rasterize Rasterize the entire label before exporting to PDF
#'   (logical: FALSE)
#' @param format Output format in complete mode: "pdf", "png" (one image per
#'   page) or "zpl" (Zebra thermal printers, one label per ZPL block; use the
#'   printer resolution as `dpi`, e.g. 203 or 300) (string: "pdf")
#' @param template Sheet template from [label_template()]. Places each label
#'   at the exact position of a commercial label sheet; `paper` and `margin`
#'   are then ignored (list: NULL)
#'
#' @return Path of the output file (complete mode)
#'
#' @import ggplot2
#' @importFrom sysfonts font_add_google
#' @importFrom cowplot draw_plot
#' @importFrom grid grid.raster
#' @importFrom magick image_read
#' @importFrom showtext showtext_auto
#' @importFrom utils head
#'
#' @export
#'
#' @examples
#'
#' library(huito)
#' 
#' fb <- fieldbook
#' 
#' label <- fb %>% 
#'   label_layout(size = c(10, 2.5)
#'              , border_color = "blue"
#'              ) %>%
#'   include_image(
#'     value = system.file("img", "inkaverse.png", package = "huito")
#'     , size = c(2.2, 2.4)
#'     , position = c(1.2, 1.25)
#'     #, opts = list("image_rotate(0)", "image_charcoal()")
#'     ) %>%
#'   include_barcode(
#'     value = "barcode"
#'     , size = c(2.5, 2.5)
#'     , position = c(8.2, 1.25)
#'     ) %>%
#'   include_text(value = "plots"
#'                , prefix = "Plot: "
#'                , position = c(9.7, 1.25)
#'                , angle = 90
#'                , size = 15
#'                , color = "red"
#'                ) %>%
#'   include_text(value = "Inkaverse"
#'                , position = c(4.6, 2)
#'                , size = 30
#'                , color = "brown"
#'                , fontface = "italic"
#'                ) %>%
#'   include_text(value = "condition"
#'                , position = c(4.6, 1.2)
#'                , size = 13
#'                , color = "orange"
#'                , prefix = "Tratamiento: "
#'                ) %>%
#'   include_text(value = "genotypes"
#'                , position = c(4.6, 0.5)
#'                , size = 13
#'                , color = "#009966"
#'                )
#'                
#' label %>% label_print(mode = "sample")
#'   

label_print <- function(label
                        , mode = "sample"
                        , filename = "labels"
                        , margin = 0.04
                        , paper = c(21.0, 29.7)
                        , units = "cm"
                        , viewer = FALSE
                        , smpres = 200
                        , nlabels = NA
                        , dpi = 300
                        , rasterize = FALSE
                        , format = "pdf"
                        , template = NULL
) {
  
  if (FALSE) {
    
    mode = "s"
    filename = "labels"
    margin = 0
    paper = c(21.0, 29.7)
    units = "cm"
    viewer = FALSE
    smpres = 200
    nlabels = NA
    dpi = 300
    rasterize = FALSE
    
  }
  
  # args ------------------------------------------------------------------
  
  mode <- match.arg(mode, c("complete", "sample", "preview"))

  format <- match.arg(tolower(format), c("pdf", "png", "zpl"))

  if (!is.null(template) && !inherits(template, "huito_template")) {
    template <- label_template(template)
  }
  
  dpi <- if(any(is.null(dpi)) || any(is.na(dpi)) || any(dpi == "")) {
    300
  } else if(is.character(dpi)) {
    as.numeric(dpi)
  } else {dpi}
  
  rasterize <- isTRUE(rasterize)

  rasterize_pdf_file <- function(pdf_path, dpi) {
    
    pdf_path %>%
      magick::image_read_pdf(density = dpi) %>%
      magick::image_write(
        path = pdf_path
        , format = "pdf"
        , density = paste0(dpi, "x", dpi)
      )
    
    invisible(pdf_path)
    
  }
  
  if (!tibble::is_tibble(label$data)) {
    
    label$data <- list(huito = NA) %>% 
      tibble::enframe()
    
  } 
  
  # -------------------------------------------------------------------------
  
  paper <- if(any(is.null(paper)) || any(is.na(paper)) || any(paper == "")) {
    c(21.0, 29.7)
  } else if(is.character(paper)) {
    paper %>%
      gsub("[[:space:]]", "", .) %>%
      strsplit(., "[*]") %>%
      unlist() %>% as.numeric()
  } else {paper}
  
  margin <- if(any(is.null(margin)) || any(is.na(margin)) || any(margin == "") ) {
    rep(0, times = 4)
  } else if(is.character(margin)) {
    margin %>%
      gsub("[[:space:]]", "", .) %>%
      strsplit(., "[*]") %>%
      unlist() %>% as.numeric()
  } else if (length(margin) == 1 && is.numeric(margin)) {
    rep(margin, times = 4)
  } else {margin}
  
  # -------------------------------------------------------------------------
  
  fb <- if(mode == "sample" | mode == "preview") {
    
    label$data %>% dplyr::slice_sample(n = 1)
    
  } else if (mode == "complete") {
    
    label$data %>% 
      { if(!is.na(nlabels)) { head(x = ., nlabels) } else {.} }
    
  } 
  
  # parameters --------------------------------------------------------------
  
  info <- fb %>%
    dplyr::mutate(nlabel = row.names(.)) %>%
    dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) %>%
    tidyr::pivot_longer(!"nlabel"
                        , names_to = "row"
                        , values_to = "info") 
  
  opts <- label$opts %>% 
    dplyr::mutate(nlayer = dplyr::case_when(
      .data$element %in% "label" ~ "0-99"
      , TRUE ~ as.character(.data$nlayer)
    )) %>%  
    tidyr::separate_rows("nlayer", sep = "-") %>% 
    dplyr::rename(class = "element") %>% 
    dplyr::mutate(type = dplyr::case_when(
      .data$value %in% info$row ~ "dynamic"
      , TRUE ~ "static"
    )) %>%
    dplyr::mutate(row = dplyr::case_when(
      .data$option %in% "value" ~ as.character(.data$value)
      , .data$class %in% "label" ~ "template"
    )) %>% 
    tidyr::fill("row")
  
  # -------------------------------------------------------------------------
  
  label_opts <- opts %>% 
    dplyr::filter(.data$nlayer %in% 0) %>% 
    dplyr::select("option", "value") %>% 
    tibble::deframe()
  
  label_dimension <- label_opts$size %>% 
    strsplit(split = "[*]") %>% 
    unlist() %>% 
    as.numeric()
  
  nlabels <- nrow(fb)
  
  # -------------------------------------------------------------------------
  
  dynamic <- opts %>% 
    dplyr::filter(.data$type %in% "dynamic") %>% 
    dplyr::select(!"row") %>% 
    dplyr::rename(row = "value") %>% 
    merge(info, ., by.y = "row") %>% 
    dplyr::rename(value = "info") %>% 
    dplyr::select("class", "nlabel", "nlayer", "type", "option", "value") %>% 
    dplyr::arrange(.data$nlabel, .data$nlayer) %>% 
    dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) %>% 
    tibble::tibble()
  
  static <- opts %>% 
    dplyr::filter(.data$type %in% "static") %>% 
    data.frame(., nlabel = rep(1:nlabels, ea = NROW(.))) %>% 
    dplyr::select("class", "nlabel", "nlayer", "type", "option", "value") %>% 
    dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) 
  
  cols <- c(value = NA_real_
            , angle = NA_real_
            , position = NA_real_
            , size = NA_real_
            , font = NA_real_
            , fontface = NA_real_
            , margin = NA_real_
            , panel_color = NA_real_
            , panel_size = NA_real_
            , prefix = NA_real_
            , opts = NA_real_
            , code = NA_real_
            , to = NA_real_
            , linewidth = NA_real_
            , linetype = NA_real_
            , radius = NA_real_
            , max_width = NA_real_
  )
  
  dt2label <- dplyr::bind_rows(dynamic, static) %>% 
    dplyr::select(!"type") %>% 
    dplyr::mutate(dplyr::across("value", ~na_if(., "NA"))) %>% 
    tidyr::pivot_wider(names_from = "option", values_from = "value") %>% 
    dplyr::arrange(.data$nlabel, .data$nlayer) %>% 
    tibble::add_column(!!!cols[!names(cols) %in% names(.)]) %>% 
    tidyr::separate("position", c("X", "Y"), remove = F, sep = "[*]", fill = 'right') %>%
    tidyr::separate("size", c("W", "H"), remove = F, sep = "[*]", fill = 'right') %>% 
    tidyr::separate("to", c("X2", "Y2"), remove = F, sep = "[*]", fill = 'right') %>% 
    dplyr::mutate(code = dplyr::coalesce(as.character(.data$code), "qr")) %>% 
    dplyr::mutate(max_width = suppressWarnings(as.numeric(.data$max_width))) %>% 
    dplyr::mutate(border_width = dplyr::case_when(
      .data$border_width %in% 0 & .data$class %in% "label" ~ "element_blank()"
      , .data$border_width > 0 & .data$class %in% "label" ~ paste0("element_rect(fill = NA, colour = , '", .data$border_color ,"'"
                                                                   , ", linewidth =", .data$border_width, ")")
      , TRUE ~ as.character(.data$border_width)
    )) %>% 
    dplyr::mutate(margin = dplyr::case_when(
      .data$class %in% "label" ~ paste0("c(", paste0({{margin}}, collapse = ","), ")")
      , TRUE ~ as.character(.data$margin)
    ))
  
  # unite-data --------------------------------------------------------------
  
  tolabel <- dt2label %>%
    dplyr::mutate(layer = dplyr::case_when(
      
      .data$class %in% "label" & .data$nlayer %in% 0 ~ paste0("cowplot::ggdraw(xlim = c(0,",  .data$W ,")"
                                                              , ", ylim = c(0,", .data$H, ")"
                                                              , ", clip = 'on')"
      )
      
      , .data$class %in% "label" & .data$nlayer %in% 99 ~ paste0("theme(panel.background = element_rect(fill = '" , .data$color, "'"
                                                                 , ", colour = NA)"
                                                                 , ", panel.border = ", .data$border_width
                                                                 , ", plot.margin = unit(", .data$margin, ", '", .data$units, "')"
                                                                 , ", complete = TRUE)"
      )
      
      , .data$class %in% "text" ~ paste0("do.call(cowplot::draw_label"
                                         , ", list(label = '", paste0(.data$prefix,.data$value), "'"
                                         , ", x = ", .data$X
                                         , ", y = ", .data$Y
                                         , ", size = ", dplyr::if_else(
                                           is.na(.data$max_width)
                                           , as.character(.data$size)
                                           , paste0("text_fit('", paste0(.data$prefix, .data$value), "'"
                                                    , ", size = ", .data$size
                                                    , ", max_width = ", .data$max_width
                                                    , ", font = '", .data$font, "'"
                                                    , ", fontface = '", .data$fontface, "'"
                                                    , ", units = '", label_opts$units, "')"))
                                         , ", angle = ", .data$angle
                                         , ", fontfamily = '", .data$font, "'"
                                         , ", fontface = '", .data$fontface, "'"
                                         , ", color = '", .data$color, "'"
                                         , ", ", .data$opts
                                         , "))")
      
      , .data$class %in% "barcode" ~ paste0("cowplot::draw_plot(barcode_", .data$code
                                            , "('", .data$value , "'"
                                            , ", color = '", .data$color, "')"
                                            , ", x =", X, ", y =", Y
                                            , ", width =", W, ", height =", H
                                            , ", halign = 0.5, valign = 0.5"
                                            , ", hjust = 0.5, vjust = 0.5"
                                            , ")")
      
      , .data$class %in% "image" ~ paste0("cowplot::draw_plot("
                                          , "grid::rasterGrob(image_import("
                                          , "'", .data$value, "'"
                                          , ", '", .data$opts, "'"
                                          , ")"
                                          , ", width = grid::unit(1, 'npc')"
                                          , ", height = grid::unit(1, 'npc')"
                                          , ")"
                                          , ", x =", .data$X, ", y =", .data$Y
                                          , ", width =", .data$W, ", height =", .data$H
                                          , ", halign = 0.5, valign = 0.5"
                                          , ", hjust = 0.5, vjust = 0.5"
                                          , ")")
      
      , .data$class %in% "line" ~ paste0("cowplot::draw_grob(grid::segmentsGrob("
                                         , "x0 = ", .data$X, " / ", label_dimension[1]
                                         , ", y0 = ", .data$Y, " / ", label_dimension[2]
                                         , ", x1 = ", .data$X2, " / ", label_dimension[1]
                                         , ", y1 = ", .data$Y2, " / ", label_dimension[2]
                                         , ", gp = grid::gpar(col = '", .data$color, "'"
                                         , ", lwd = ", .data$linewidth, " * ggplot2::.pt"
                                         , ", lty = '", .data$linetype, "'"
                                         , ", lineend = 'butt'))"
                                         , ", x = 0, y = 0"
                                         , ", width = ", label_dimension[1]
                                         , ", height = ", label_dimension[2], ")")

      , .data$class %in% "box" ~ paste0("cowplot::draw_grob(grid::roundrectGrob("
                                        , "r = grid::unit(", .data$radius, ", 'snpc')"
                                        , ", gp = grid::gpar(fill = '", .data$color, "'"
                                        , ", col = '", .data$border_color, "'"
                                        , ", lwd = ", .data$linewidth, " * ggplot2::.pt"
                                        , ", lty = '", .data$linetype, "'))"
                                        , ", x = ", .data$X, ", y = ", .data$Y
                                        , ", width = ", .data$W, ", height = ", .data$H
                                        , ", hjust = 0.5, vjust = 0.5)")

      , .data$class %in% "shape" ~ paste0("cowplot::draw_plot(huito::shape_"
                                          , .data$value
                                          , "(size = ", .data$size
                                          , ", border_width = ", .data$border_width
                                          , ", background = '", .data$color
                                          , "', border_color = '", .data$border_color
                                          , "', panel_color = '", .data$panel_color
                                          , "', panel_size = ", .data$panel_size
                                          , ")"
                                          , ", width = ", .data$size
                                          , ", height = ", .data$size
                                          , ", x = ", .data$X, ", y = ", .data$Y
                                          , ", halign = 0.5, valign = 0.5"
                                          , ", hjust = 0.5, vjust = 0.5"
                                          , ")")
    )) %>%
    dplyr::select("nlayer", "nlabel", "layer") %>%
    dplyr::mutate(dplyr::across(c("nlayer", "nlabel"), as.numeric)) %>%
    dplyr::arrange(.data$nlayer, .data$nlabel, .by_group = T) %>% 
    dplyr::select(!"nlayer") %>% 
    replace(is.na(.), 0)
  
  # -------------------------------------------------------------------------
  
  showtext::showtext_auto(enable = TRUE)
  
  if (mode =="sample"| mode == "preview") {
    
    layers <- tolabel %>%
      dplyr::filter(.data$nlabel %in% c(0, 1)) %>%
      dplyr::select("layer") %>%
      tibble::deframe() %>%
      paste0(., collapse = " + ")
    
    label_print <- eval(parse(text = paste(layers))) 
    
    label_sample <- file.path(
      tempdir()
      , "sample.pdf"
    )
    
    ancho <- (margin[4] + label_dimension[1] + margin[2])
    alto <- (margin[1] + label_dimension[2] + margin[3])
    
    ggplot2::ggsave(
      filename = label_sample
      , plot = label_print
      , units = label_opts$units
      , width = ancho
      , height = alto
      , dpi = dpi
      , limitsize = FALSE
    )
    
    if(rasterize) {
      
      rasterize_pdf_file(label_sample, dpi = dpi)
      
    }
    
    if(isFALSE(viewer)) {
      
      label_sample %>% 
        magick::image_read_pdf(density = smpres) %>% 
        plot(grDevices::as.raster(.))
      
    } else {
      
      label_sample %>% 
        magick::image_read_pdf(density = smpres) %>% 
        print()
    }
    
  }
  
  # -------------------------------------------------------------------------
  
  if (mode =="complete") {
    
    label_list <- 1:nlabels %>%
      purrr::map(function(x) {
        
        layers <- tolabel %>%
          dplyr::filter(.data$nlabel %in% c(0, x)) %>%
          dplyr::select("layer") %>%
          tibble::deframe() %>%
          paste0(., collapse = " + ")
        
        eval(parse(text = paste(layers)))
        
      })
    
    out_base <- sub("\\.(pdf|png|zpl)$", "", filename, ignore.case = TRUE)
    
    # zpl: one bitmap block per label -----------------------------------------
    
    if (format == "zpl") {
      
      label_width <- (margin[4] + label_dimension[1] + margin[2])
      label_height <- (margin[1] + label_dimension[2] + margin[3])
      
      file_output <- paste0(out_base, ".zpl")
      
      label_list %>% 
        purrr::map_chr(function(plot) {
          zpl_label(plot
                    , width = label_width
                    , height = label_height
                    , units = label_opts$units
                    , dpi = dpi)
        }) %>% 
        writeLines(con = file_output, sep = "")
      
      showtext::showtext_auto(enable = FALSE)
      
      return(invisible(file_output))
      
    }
    
    # pages -------------------------------------------------------------------
    
    if (!is.null(template)) {
      
      tpl <- template_in_units(template, label_opts$units)
      
      if (any(abs(tpl$size - label_dimension) > 0.05)) {
        warning("The label size (", paste(label_dimension, collapse = " x ")
                , ") differs from the template label size ("
                , paste(round(tpl$size, 2), collapse = " x "), ")", call. = FALSE)
      }
      
      per_page <- tpl$ncol * tpl$nrow
      
    } else {
      
      label_width <- (margin[4] + label_dimension[1] + margin[2])
      label_height <- (margin[1] + label_dimension[2] + margin[3])
      
      ncol <- (paper[1]/label_width) %>% trunc()
      nrow <- (paper[2]/label_height) %>% trunc()
      
      if (ncol < 1 || nrow < 1) {
        stop("The label (with margins) is bigger than the paper", call. = FALSE)
      }
      
      per_page <- ncol * nrow
      
    }
    
    pages <- ceiling(nlabels/per_page)
    
    grids <- seq(from = 0, to = nlabels, by = per_page) %>% 
      utils::head(., pages)
    
    file_output <- paste0(out_base, ".pdf")
    
    pdf <- 1:length(grids) %>%
      purrr::map(function(x) {
        
        ini <- grids[x] + 1
        fin <- min(grids[x] + per_page, nlabels)
        
        plotlabs <- label_list[c(ini:fin)]
        
        pdf_file <- file.path(
          tempdir()
          , "label" %>% paste0(., x,".pdf")
        )
        
        if (!is.null(template)) {
          
          page <- template_page(plotlabs, tpl)
          ancho <- tpl$paper[1]
          alto <- tpl$paper[2]
          
        } else {
          
          page <- cowplot::plot_grid(
            plotlist = plotlabs
            , ncol = ncol
            , nrow = nrow
          )
          ancho <- ncol*label_width
          alto <- nrow*label_height
          
        }
        
        cowplot::ggsave2(
          filename = pdf_file
          , plot = page
          , units = label_opts$units
          , width = ancho
          , height = alto
          , dpi = dpi
          , limitsize = FALSE
        )
        
      }) %>%
      pdftools::pdf_combine(
        input = .
        , output = file_output
      ) 
    
    if(rasterize) {
      
      rasterize_pdf_file(file_output, dpi = dpi)
      
    }
    
    showtext::showtext_auto(enable = FALSE)
    
    if (format == "png") {
      
      png_files <- paste0(out_base, "-", seq_len(pages), ".png")
      
      for (i in seq_len(pages)) {
        
        pdftools::pdf_render_page(file_output, page = i, dpi = dpi) %>% 
          magick::image_read() %>% 
          magick::image_write(path = png_files[i], format = "png")
        
      }
      
      unlink(file_output)
      
      return(invisible(png_files))
      
    }
    
    path <- file_output
    
  }
  
}