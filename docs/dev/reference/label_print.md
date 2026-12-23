# Label print

Generate labels based in a data frame

## Usage

``` r
label_print(
  label,
  mode = "sample",
  filename = "labels",
  margin = 0.04,
  paper = c(21, 29.7),
  units = "cm",
  viewer = FALSE,
  smpres = 200,
  nlabels = NA,
  dpi = 300,
  rasterize = FALSE,
  format = "pdf",
  template = NULL
)
```

## Arguments

- label:

  Data frame to build the labels or n repeated labels (table/numeric)

- mode:

  Label generation (string: "sample/preview", "complete")

- filename:

  Labels file name (string: "labels")

- margin:

  Labels margins. margin(numeric vector: t = 0, r = 0, b = 0, l = 0)

- paper:

  Paper size. Default A4 (numeric vector: 21.0 x 29.7)

- units:

  Units for the label options (string: "cm")

- viewer:

  Visualization of the label (logial: FALSE)

- smpres:

  Sample resolution if viewer = TRUE (numeric: 200)

- nlabels:

  Number of labels to generate (numeric: NA)

- dpi:

  Output resolution in dots per inch for rasterized elements

- rasterize:

  Rasterize the entire label before exporting to PDF (logical: FALSE)

- format:

  Output format in complete mode: "pdf", "png" (one image per page) or
  "zpl" (Zebra thermal printers, one label per ZPL block; use the
  printer resolution as `dpi`, e.g. 203 or 300) (string: "pdf")

- template:

  Sheet template from
  [`label_template()`](https://huito.inkaverse.com/dev/reference/label_template.md).
  Places each label at the exact position of a commercial label sheet;
  `paper` and `margin` are then ignored (list: NULL)

## Value

Path of the output file (complete mode)

## Examples

``` r

library(huito)

fb <- fieldbook

label <- fb %>% 
  label_layout(size = c(10, 2.5)
             , border_color = "blue"
             ) %>%
  include_image(
    value = system.file("img", "inkaverse.png", package = "huito")
    , size = c(2.2, 2.4)
    , position = c(1.2, 1.25)
    #, opts = list("image_rotate(0)", "image_charcoal()")
    ) %>%
  include_barcode(
    value = "barcode"
    , size = c(2.5, 2.5)
    , position = c(8.2, 1.25)
    ) %>%
  include_text(value = "plots"
               , prefix = "Plot: "
               , position = c(9.7, 1.25)
               , angle = 90
               , size = 15
               , color = "red"
               ) %>%
  include_text(value = "Inkaverse"
               , position = c(4.6, 2)
               , size = 30
               , color = "brown"
               , fontface = "italic"
               ) %>%
  include_text(value = "condition"
               , position = c(4.6, 1.2)
               , size = 13
               , color = "orange"
               , prefix = "Tratamiento: "
               ) %>%
  include_text(value = "genotypes"
               , position = c(4.6, 0.5)
               , size = 13
               , color = "#009966"
               )
               
label %>% label_print(mode = "sample")

  
```
