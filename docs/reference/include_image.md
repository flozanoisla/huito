# Image layer

Insert image in label

## Usage

``` r
include_image(
  label,
  value,
  size,
  position = NA,
  type = "static",
  units = "cm",
  opts = NA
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

- units:

  units for the label options

- opts:

  R magick functions, e.g. `list("image_rotate(90)")`. Only functions
  that transform the image are allowed, with constant values as
  arguments

## Value

data frame

## Examples

``` r

library(huito)

label <- label_layout(size = c(10, 2.5), border_color = "blue") %>%
  include_image(
    value = system.file("img", "inkaverse.png", package = "huito")
    , size = c(2.4, 2.4)
    , position = c(1.2, 1.25)
    )
```
