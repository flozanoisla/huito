# Barcode layer

Insert barcode in label

## Usage

``` r
include_barcode(
  label,
  value,
  size,
  position = NA,
  type = "static",
  color = "auto",
  units = "cm",
  code = "qr"
)
```

## Arguments

- label:

  label output

- value:

  column or path

- size:

  image size

- position:

  position coordinate

- type:

  type of entry: dynamic or static

- color:

  bar color (string: "black"; "auto" means black)

- units:

  units for the label options

- code:

  barcode symbology: "qr" (QR code) or "code128" (linear Code 128)
  (string: "qr")

## Value

data frame

## Examples

``` r

library(huito)

label <- label_layout(data = fieldbook
                      , size = c(10, 2.5)
                      ) %>%
  include_barcode(value = "barcode"
                  , code = "code128"
                  , size = c(6, 1.2)
                  , position = c(5, 1.6)
                  ) %>%
  include_text(value = "barcode"
               , position = c(5, 0.5)
               , size = 8
               )

label %>% label_print(mode = "sample")

```
